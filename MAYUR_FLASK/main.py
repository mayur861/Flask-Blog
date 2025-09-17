from unittest.result import STDERR_LINE

from flask import Flask, render_template, request , session ,redirect
from flask_sqlalchemy import SQLAlchemy
from werkzeug.utils import secure_filename
from flask_mail import Mail
from datetime import datetime
import smtplib
import math
import os
import ssl
import json

with open("config.json" ,"r") as c:
    parms = json.load(c)["parms"]

local_server = True
app = Flask(__name__)
app.secret_key = 'super-secret-key'

app.config.update(
    MAIL_SERVER = 'smtp.gmail.com',
    MAIL_PORT = '465',
    MAIL_USE_SSL = True,
    MAIL_USERNAME = parms['gmail-user'],
    MAIL_PASSWORD = parms['pass-user']
)
mail =Mail(app)
if(local_server):
    app.config['SQLALCHEMY_DATABASE_URI'] = parms["local_url"]
else:
    app.config["SQLALCHEMY_DATABASE_URI"] = parms["prod_url"]


db = SQLAlchemy(app)

class Contact(db.Model):
    sno = db.Column(db.Integer, primary_key=True)
    name = db.Column(db.String(80), nullable=False)
    email = db.Column(db.String(50), nullable=False)
    phone_number = db.Column(db.String(12), nullable=False)
    message = db.Column(db.String(120), nullable=False)
    date = db.Column(db.DateTime, default=datetime.utcnow())



class Post(db.Model):
    sno = db.Column(db.Integer, primary_key=True)
    title = db.Column(db.String(20), nullable=False)
    subtitle = db.Column(db.String(20), nullable=False)
    slug = db.Column(db.String(25), nullable=False)
    content = db.Column(db.String(120), nullable=False)
    img_file = db.Column(db.String(12), nullable=True)
    date = db.Column(db.DateTime, nullable=datetime.utcnow())



@app.route("/")
def home():
    post = Post.query.filter_by().all()[0:parms['no_of_post']]
    return render_template('index.html', parms  = parms , post = post)

@app.route("/about.html")
def about():
    return render_template('about.html', parms = parms)


# somewhere after creating app:
app.config['UPLOAD_FOLDER'] = parms.get('upload_location', 'static/uploads')
os.makedirs(app.config['UPLOAD_FOLDER'], exist_ok=True)

@app.route("/uploader", methods=['GET', 'POST'])
def uploader():
    if 'user' in session and session['user'] == parms['admin_user']:
        if request.method == 'POST':
            if 'file1' not in request.files:
                return "No file part in request", 400
            f = request.files['file1']
            if f.filename == '':
                return "No file selected", 400

            filename = secure_filename(f.filename)
            save_path = os.path.join(app.config["UPLOAD_FOLDER"], filename)
            f.save(save_path)
            return "uploaded successfully"
    # optionally, redirect or render a page if not logged in:
    return redirect('/dashboard.html')


@app.route("/logout")
def logout():
    session.pop('user')
    return redirect('/dashboard.html')





@app.route("/dashboard.html", methods =['GET','POST'])
def dashboard():

    if ('user' in session and session['user'] == parms['admin_user']):
        post = Post.query.all()
        return render_template('dashboard.html',parms =parms , post = post)

    if request.method == 'POST':

        username = request.form.get('uname')
        userpass = request.form.get('pass')
        if (username == parms['admin_user'] and userpass == parms['admin_password']):
            post = Post.query.all()
            session['user'] =username
            return render_template('dashboard.html',parms = parms , post= post)
    return render_template('login.html', parms = parms)

@app.route("/post.html/<string:post_slug>", methods =['GET'])
def post_route(post_slug):
    post = Post.query.filter_by(slug = post_slug).first()


    return render_template("post.html", parms = parms, post = post)




@app.route("/edit.html/<string:sno>", methods=['GET', 'POST'])
def edit(sno):
    if ('user' in session and session['user'] == parms['admin_user']):
        if request.method == "POST":
            box_title = request.form.get('title')
            subtitle = request.form.get('subtitle')
            slug = request.form.get('slug')
            content = request.form.get('content')
            img_file = request.form.get('img_file')
            date = datetime.now()

            if sno == '0':
                 post = Post(title=box_title, slug=slug, content=content, subtitle=subtitle, img_file=img_file, date=date)
                 db.session.add(post)
                 db.session.commit()
            else:
                post = Post.query.filter_by(sno=sno).first()
                post.title = box_title
                post.subtitle = subtitle
                post.slug = slug
                post.content = content
                post.img_file = img_file
                post.date = date
                db.session.commit()
                return redirect('/edit/' + sno)

        post = Post.query.filter_by(sno=sno).first()
        return render_template('edit.html',parms =parms  ,post=post)

@app.route("/contact.html", methods=['GET', 'POST'])
def contact():
    if request.method == 'POST':
        name = request.form.get('name')
        email = request.form.get('email')
        phone = request.form.get('phone')
        message = request.form.get('message')

        entry = Contact(name=name, phone_number=phone, message=message, email=email)
        db.session.add(entry)
        db.session.commit()
        # ''' mail.send_message('new message from blog '+ name ,
        #                   sender = email,
        #                   recipients = [parms['gmail-user']],
        #                   body = message +"\n" + phone
        #                   )'''
        try:
            context = ssl.create_default_context()
            with smtplib.SMTP_SSL("smtp.gmail.com", 465, context=context) as server:
                server.login(parms["gmail-user"], parms["pass-user"])
                subject = f"New message from blog: {name}"
                body = f"Name: {name}\nEmail: {email}\nPhone: {phone}\nMessage: {message}"
                message_final = f"Subject: {subject}\n\n{body}"
                server.sendmail(email, parms["gmail-user"], message_final)
        except Exception as e:
            print("Email sending failed:", e)

        return render_template("contact.html", parms=parms)

    return render_template('contact.html', parms = parms)



if __name__ == "__main__":
    app.run(debug=True)


