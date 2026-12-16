Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.143
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797452488;
	b=MPxFKR3qK9lproqbtZSktcgf0rC65SQ080KUA2iAVHOGMlZXFLxtT4lW5WUVen3BuVbX
	 29rUE+QxzoG9Du8OV2c0TuMQGV4D9uVZFiOaihhHuTSx4m4RRcVWcZwSLkPYLjP5U9C3K
	 mqQM9kMETwvrCu+Ker/PuybqJFWXAUCuTGrotMmtBW/wpmM2E/GLDTzwIRolcQ69dF+km
	 UTS6YPXDpRmPBgiHz2ghQVNhZxbGcjPhRtO8XgHVkyzbvK5NZcUmIZ8NT1fv4ETro4yX9
	 jrdOT+pCxwx6a1+wSC2nqU9cIWFMZG/YO+B0GsFqIsmRdP7PY8ewCEvKVrknOTYXMLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797452488;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=hjNSHXermV/lkXrSSqVd/tyqNZ+0K8Tdapv/yiYAw38=;
	b=JI9OkK+FU022FZuy2uisNTxYii9Tmsu7bUAtrVtMeoeKgAFJ6dMY8Y0QCfkXfcEgS7Kh
	 8vBKke6tt6hCH4O5eYUGbuG3XlQGktogoCmObhkshqOjfcsFY+k4kDnrOpiVIxYNAjRE3
	 yyjVYSrttCTxgJjvtNxsTiSarL9bB985mGG98rdL5L2w3dwvSj//cilWKL0xR5nlVHVFA
	 YrMTXTVWobL8Cja0SOHRy5dnPiVjjAJF52XzPwKDshd6KDOX0qGsHVnAfor4uAvXrFHsD
	 LU+449ygpkGvimAFy31RITmS3zmOrrj0hc+TnCQiX/NCscFT8AnQrT5jnbsH2Ndfl7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=AM9qwtc0;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=eRB4ikvz;
	arc=none smtp.remote-ip=202.12.124.143
Received: from flow-b8-smtp.messagingengine.com (flow-b8-smtp.messagingengine.com [202.12.124.143])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B1AB60A382E
	for <linux-security-module@vger.kernel.org>; Wed, 16 Dec 2026 20:21:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B1AB60A382E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=AM9qwtc0;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=eRB4ikvz
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.stl.internal (Postfix) with ESMTP id 9A69113007AA
	for <linux-security-module@vger.kernel.org>; Wed, 16 Dec 2026 15:21:20 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-02.internal (MEProxy); Wed, 16 Dec 2026 15:21:20 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797452475;
	 x=1797456075; bh=hjNSHXermV/lkXrSSqVd/tyqNZ+0K8Tdapv/yiYAw38=; b=
	AM9qwtc0UZV0Ivq9Rcdgonfw4ykNVSBms74nCOj/LeMLCBPCRYTVRmfC5znOUUgH
	o3Rx7bhXdjlhTFK8jgrdP8cUNA32onSjwRkwltv98aKT5vmlk/gxZcycleQ49ZJx
	5oJPvAPwVpUj8Ejf7O3GgpYsBRFp0RaNIn6/GHy48FHL3eTW4W/D/xEqLUjb+Du1
	J6qYkdswwzMok0YhIvAHumAM0cavb6WdAMqYSaPsU46/837fujam9FK4F5maL4L5
	5kLaL+geVeGDXFliWRpZt/tEMLRg2DiVNUYyILYFGOA/P7+yxiwEUIvKOKAhsyLB
	zR5Ox3gyE1T6zJJNY1t/4w==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797452475; x=
	1797456075; bh=hjNSHXermV/lkXrSSqVd/tyqNZ+0K8Tdapv/yiYAw38=; b=e
	RB4ikvz+5LxxSeHopxz9xnztNT+6t3+zJmgib8zbw+PL1u3/0FrksL6Wb8/vCaef
	f8mxUUs0hfrXYno6w44BWZAVqOB6dIrYLMGHDpIr6Mzm3TAs0u8Enpe37VMTZ7OX
	k6t2jOtYLmlgELtNgctBs4fIOrhLye0Nxfn5L3cQ0g5SRBfedPc2cvJ/l54L5Isg
	r1yoUAFg+Y8KtYTD2M4pix9mSWV+Pdu7P+O0Vf5l+ctayJsHRm+745KpYMbaMHjd
	f1n4DhqPHFYqjkp3WmkAMcszzNC+rppRZ+AVCmeiSChwRiUcW991LkVA2lZWcWUB
	Osxk2ow6IF3klnvl07z1Q==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797452475; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PGxpbnV4LXNlY3VyaXR5LW1vZHVsZUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:BJ/smO3ae72szJmK5i6WnV0d5rVfrvMK+LjVfpqptAFyuml
	rX6XcAKuMk/RMRlKTwSZTZnlcgv2fd+pXzcYNTapfRsI8ZfoE52np7qIi1G0fimA
	7MrxT6ObddDrU0kWv7OaPLQl+TIL6NY/uJeTe4i2GhVqJjSqzeHqisvdZt+9L2l1
	snyengE31B2Xyighyk5MonwYyz2/RdrEJjeWKVD2X+WHu6H4ZPftZoFdXOce2Obx
	PcioN/B0517tGXdicJB3QpsWUkR1jXUodtAdD+JP4f5P/LjkOFkM5PhqsiOORgKV
	GqajNleVNxSh26HbRXKB3f0kBzho8KGpqZEuLng==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:EkLmfP/MKgOi24WHhoUkvIT0O/8gcBcwuvSryUT19Xo=:BKOj62bwIL33Mm+7C6JXOaCHHURMvW2BkdnlXfvVSKY=;
X-ME-Sender: <xms:u_Iia_VtXM70tpbhV3NGDBmer7leNfURAdlNX3drKAxLxlyWRQ-qww>
    <xme:u_IiaybDj5eOOJ9DxBK0yKbULI-KDt3YpCjCEU8njAjQyUR1Y7f3jMoFos4E3QNy3
    23l3_cKhgSDn6s5ooEwL5DYPvxQLPX7zDGIiETgetdVHOp8MBEsVOQ>
X-ME-Proxy-Cause: dmFkZTER5a8lBj2LPZqsEzJaC2ErLDvv880BZ7sUETD8ynV/bNb6FMrVvlK3Jyaz6P31PB
    Ox1pT6JdQIAMmWkGcC2HZxw+OYnPiW6e+frjsSlRCoD59LJKvmjfUYAY3cVWCjm1ZapI8p
    /aaBYyI0wWYFkZ3uumonzI+H5FJCNaQUZTsfn29UQhmZOUQ+ayV4VFPEAZogY96XK8BnFp
    TxPVTAfEUq597V2dfp8XRE6wCd9G47K0QwNKggfFn4p2oyjUgpH4F2UaM9e0Yzs5GiTNkd
    hs/G7UN0cmNRARKE3lf01pl/g1/v3WI/Mj3yRqIySyiADuK3gsVF4UiZAhdRD5Ao/jUInd
    vSG4NjNndomKCRJOUv67WmRONba3p+QgxvxQY3zsPiDZGeksj9Tz3KzRvO0WaJ7B5MkASB
    zNa2iVbIElS/lzG93MC+/+fKROlZze4fe67DxvbNKTEFoB/5w/hCEDZO8qZ985Y0B2m9vi
    Cr/KkPSH0cEmd4S1oJf2zyh+cN3cHrVV5HPt7xahxLjZ5JVKSg5kUFVamuf3py2Mk1qIKH
    al7IoZQofKkN7ADNDa8pvawgQOsrYoAnlppDVj5744ATTYn/pZjlHiaYSGSCxqhT1yrIUc
    QtI1A7SLnGuIRWZW5tpBb+BjjOTcbS59f9S9CieJ5ouYEP/Yq8u0yXhdTvEA
X-ME-Proxy: <xmx:u_IiawaNjNx9RJMUpY-rKc-s1rKzAQzeQy46uX_B_iQtvWEQ6A-O_Q>
    <xmx:u_Iia9d1xJBrCmQ7CIZTAUEISn1FqTI6fE_7B6N-5k_3qF17qnVyug>
    <xmx:u_Iia1CeJK3eNwQeVHQEBRtiBTGAw8lR13dgUdkRwgUjatBfVH3JeA>
    <xmx:u_Iia1UzPPY_VnTa9LchdY8A_fBtWqmZsfQ80eFod7C60P6EXajuxg>
    <xmx:u_IiawLwAz9yqttA9i_u8NUe3rEyFUggiqb97FyD2Rn0Kpr-b__oXhIf>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 4E38AB60070; Wed, 16 Dec 2026 15:21:14 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: Ag91wvT7BWfZ
Date: Wed, 16 Dec 2026 15:20:53 -0500
From: "Josef Bacik" <josef@bacik.io>
To: "Christian Brauner" <brauner@kernel.org>,
 "Alexander Viro" <viro@zeniv.linux.org.uk>
Cc: "Jan Kara" <jack@suse.cz>, "Jeff Layton" <jlayton@kernel.org>,
 "Chuck Lever" <cel@kernel.org>, "Amir Goldstein" <amir73il@gmail.com>,
 "Miklos Szeredi" <miklos@szeredi.hu>, "Aleksa Sarai" <aleksa@amutable.com>,
 "Alexander Mikhalitsyn" <alexander@mihalicyn.com>,
 "Jann Horn" <jannh@google.com>, "Kees Cook" <kees@kernel.org>,
 "Andy Lutomirski" <luto@kernel.org>,
 =?UTF-8?Q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>,
 =?UTF-8?Q?G=C3=BCnther_Noack?= <gnoack@google.com>,
 "Colin Walters" <walters@verbum.org>, "Paul Moore" <paul@paul-moore.com>,
 "Serge Hallyn" <sergeh@kernel.org>, "David Howells" <dhowells@redhat.com>,
 "Jarkko Sakkinen" <jarkko@kernel.org>, "Jens Axboe" <axboe@kernel.dk>,
 "Eric Dumazet" <eric.dumazet@gmail.com>,
 "Kuniyuki Iwashima" <kuniyu@google.com>, "Paolo Abeni" <pabeni@redhat.com>,
 "Willem de Bruijn" <willemb@google.com>,
 "David S. Miller" <davem@davemloft.net>, "Jakub Kicinski" <kuba@kernel.org>,
 "Simon Horman" <horms@kernel.org>,
 "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>,
 "Jiri Slaby" <jirislaby@gmail.com>, linux-fsdevel@vger.kernel.org,
 linux-api@vger.kernel.org, linux-security-module@vger.kernel.org,
 keyrings@vger.kernel.org, netdev@vger.kernel.org, io-uring@vger.kernel.org,
 linux-kernel@vger.kernel.org
Message-Id: <20261216-b4-ofd-seals-v2-10-96cfcda62dbf@bacik.io>
In-Reply-To: <20261216-b4-ofd-seals-v2-0-96cfcda62dbf@bacik.io>
References: <20261216-b4-ofd-seals-v2-0-96cfcda62dbf@bacik.io>
Subject: [PATCH RFC v2 10/15] net: add F_OFD_SEAL_SOCKOPT
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Every task that has a socket can change its options for all others.  For
example, it can bind it to a device, or attach a filter and lock it.

Add F_OFD_SEAL_SOCKOPT, which makes setsockopt() fail with EPERM.  Control
data and MSG_DONTROUTE are options for a single message, so sending those
fails as well, except for SCM_RIGHTS and SCM_CREDENTIALS.  So does changing
the owner of the socket, since routing rules can depend on it.

getsockopt() still works, except for SCTP, which can also connect sockets
with it.  SO_DEVMEM_DONTNEED works too, because it only gives back memory.
The sockets that accept() returns don't get the seal, since whoever accepts
a connection also sets it up.

Signed-off-by: Josef Bacik <josef@bacik.io>
---
 fs/ofd_seals.c             |  3 ++-
 include/uapi/linux/fcntl.h |  1 +
 net/socket.c               | 53 +++++++++++++++++++++++++++++++++++---
 3 files changed, 53 insertions(+), 4 deletions(-)

diff --git a/fs/ofd_seals.c b/fs/ofd_seals.c
index 37e1ae22d6969..0c6a730df6cc5 100644
--- a/fs/ofd_seals.c
+++ b/fs/ofd_seals.c
@@ -26,7 +26,8 @@
 				 F_OFD_SEAL_IOCTL | F_OFD_SEAL_META)
 #define OFD_SEALS_DIR		(F_OFD_SEAL_FLAGS | F_OFD_SEAL_IOCTL | \
 				 F_OFD_SEAL_BENEATH)
-#define OFD_SEALS_SOCK		(OFD_SEALS_FILE | F_OFD_SEAL_ADDR)
+#define OFD_SEALS_SOCK		(OFD_SEALS_FILE | F_OFD_SEAL_ADDR | \
+				 F_OFD_SEAL_SOCKOPT)
 
 static unsigned int ofd_seals_known(const struct file *file)
 {
diff --git a/include/uapi/linux/fcntl.h b/include/uapi/linux/fcntl.h
index 01c306a1050ed..3011054fa0564 100644
--- a/include/uapi/linux/fcntl.h
+++ b/include/uapi/linux/fcntl.h
@@ -104,6 +104,7 @@ struct delegation {
 #define F_OFD_SEAL_IOCTL	0x0010	/* prevent most ioctls */
 #define F_OFD_SEAL_BENEATH	0x0020	/* prevent leaving the directory */
 #define F_OFD_SEAL_ADDR		0x0040	/* prevent bind() and connect() */
+#define F_OFD_SEAL_SOCKOPT	0x0080	/* prevent setsockopt() */
 
 /*
  * Types of directory notifications that may be requested.
diff --git a/net/socket.c b/net/socket.c
index ce15f75497498..0799b50288368 100644
--- a/net/socket.c
+++ b/net/socket.c
@@ -682,11 +682,19 @@ static bool sock_sealed(const struct socket *sock, unsigned int seals)
 static int sockfs_setattr(const struct mnt_idmap *idmap,
 			  struct dentry *dentry, struct iattr *iattr)
 {
-	int err = simple_setattr(&nop_mnt_idmap, dentry, iattr);
+	struct socket *sock = SOCKET_I(d_inode(dentry));
+	int err;
 
-	if (!err && (iattr->ia_valid & ATTR_UID)) {
-		struct socket *sock = SOCKET_I(d_inode(dentry));
+	/*
+	 * sk_uid is as good as SO_MARK for routing rules.  The inode lock keeps
+	 * __sock_release() from clearing sock->sk and then sock->file.
+	 */
+	if ((iattr->ia_valid & ATTR_UID) && sock->sk &&
+	    sock_sealed(sock, F_OFD_SEAL_SOCKOPT))
+		return -EPERM;
 
+	err = simple_setattr(&nop_mnt_idmap, dentry, iattr);
+	if (!err && (iattr->ia_valid & ATTR_UID)) {
 		if (sock->sk) {
 			/* Paired with READ_ONCE() in sk_uid() */
 			WRITE_ONCE(sock->sk->sk_uid, iattr->ia_uid);
@@ -827,6 +835,11 @@ static int __sock_sendmsg(struct socket *sock, struct msghdr *msg)
 	    sock_sealed(sock, F_OFD_SEAL_ADDR))
 		return -EPERM;
 
+	/* MSG_DONTROUTE is SO_DONTROUTE for one message. */
+	if ((msg->msg_flags & MSG_DONTROUTE) &&
+	    sock_sealed(sock, F_OFD_SEAL_SOCKOPT))
+		return -EPERM;
+
 	err = security_socket_sendmsg(sock, msg, msg_data_left(msg));
 
 	return err ?: sock_sendmsg_nosec(sock, msg);
@@ -2406,6 +2419,11 @@ int do_sock_setsockopt(struct socket *sock, bool compat, int level,
 	if (optlen < 0)
 		return -EINVAL;
 
+	/* SO_DEVMEM_DONTNEED only returns what a receive took. */
+	if (sock_sealed(sock, F_OFD_SEAL_SOCKOPT) &&
+	    !(level == SOL_SOCKET && optname == SO_DEVMEM_DONTNEED))
+		return -EPERM;
+
 	err = security_socket_setsockopt(sock, level, optname);
 	if (err)
 		goto out_put;
@@ -2507,6 +2525,10 @@ int do_sock_getsockopt(struct socket *sock, bool compat, int level,
 	sockopt_t opt;
 	int err;
 
+	/* SCTP can also connect a socket with this, so don't allow any of it. */
+	if (level == SOL_SCTP && sock_sealed(sock, F_OFD_SEAL_SOCKOPT))
+		return -EPERM;
+
 	err = security_socket_getsockopt(sock, level, optname);
 	if (err)
 		return err;
@@ -2693,6 +2715,26 @@ static int copy_msghdr_from_user(struct msghdr *kmsg,
 	return err < 0 ? err : 0;
 }
 
+/*
+ * Control data is mostly options for one message, so F_OFD_SEAL_SOCKOPT only
+ * allows what is passed on to the peer.
+ */
+static int sock_sealed_cmsg(struct msghdr *msg)
+{
+	struct cmsghdr *cmsg;
+
+	for_each_cmsghdr(cmsg, msg) {
+		if (!CMSG_OK(msg, cmsg))
+			return -EINVAL;
+		if (cmsg->cmsg_level == SOL_SOCKET &&
+		    (cmsg->cmsg_type == SCM_RIGHTS ||
+		     cmsg->cmsg_type == SCM_CREDENTIALS))
+			continue;
+		return -EPERM;
+	}
+	return 0;
+}
+
 static int ____sys_sendmsg(struct socket *sock, struct msghdr *msg_sys,
 			   unsigned int flags, struct used_address *used_address,
 			   unsigned int allowed_msghdr_flags)
@@ -2732,6 +2774,11 @@ static int ____sys_sendmsg(struct socket *sock, struct msghdr *msg_sys,
 		msg_sys->msg_control = ctl_buf;
 		msg_sys->msg_control_is_user = false;
 	}
+	if (ctl_len && sock_sealed(sock, F_OFD_SEAL_SOCKOPT)) {
+		err = sock_sealed_cmsg(msg_sys);
+		if (err)
+			goto out_freectl;
+	}
 	flags &= ~MSG_INTERNAL_SENDMSG_FLAGS;
 	msg_sys->msg_flags = flags;
 

