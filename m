Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.143
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797452348;
	b=2eHh1XBzG2s/R8C3ZAK/De85JuyatV3f00mHXBHv+BOkV5H+W/FR/K9IPBW6LGNXRiKF
	 V+Ca36DZ9/N2yfyI7DSXViN1IuD1KgDohwt6pfsS63PrqudZ9er5rSy4p25OoGJ8V4bcz
	 KCq1lfrgkeTO71Z6+2X967wnr73z1vAHTkbAWIFQRzAZ5ERB0PWloXws58hQbsibKtIxe
	 x8OL3ZWr0sWJdX/zzOHXNqJtk18NmBIdYK1W+uBUG5V6QkxsxI0giDN94xzv4kGKBty93
	 dyB9qS9M4A79wb9DmYrK/2oihpyT5orwEIL102SQ2R2w8gTqrkNQx+OW6PsM8Pdkbpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797452348;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:Subject:
	 Content-Type:Content-Transfer-Encoding;
	bh=BoYXRWQIPbNTP/NHEvEGskdErEEkvOZXdC2acfPy2GY=;
	b=W9dJq1RenvhvimDWPDWp8ZxwUn6ryJUwj4NPxooyfh1RxgoSBdYYOn5KZbttwOzz5k0l
	 Dk1Iy3IHlClKtiH7mELkWbC5g8+5LJBAVvHX85fNPC7IzFQMJSl4og1Gnp7e7tYIR//ex
	 /jRM/1ERLPO+pnOM1xGw9v+k1YaSwAJrlahWeA/q1dKURm2J2Py+BzXIuWO8lNLUOvgG1
	 ftmSPuDu3djeqHZQb+TzJvJgxCIqjy9j1ghaxw7v2nHUhkbWGcuVC3IhZOZCnQgrfvU6Z
	 99Hmjw5UmPwdZAkt+pQxFin4noy4+FalVBR4vltD1HEo52BSDg8YkT5IoVkxJL2yf4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=ldt6UIWZ;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=pAS49zz2;
	arc=none smtp.remote-ip=202.12.124.143
Received: from flow-b8-smtp.messagingengine.com (flow-b8-smtp.messagingengine.com [202.12.124.143])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DFE1606A68F
	for <linux-security-module@vger.kernel.org>; Wed, 16 Dec 2026 20:19:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DFE1606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=ldt6UIWZ;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=pAS49zz2
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.stl.internal (Postfix) with ESMTP id 1C7691300672
	for <linux-security-module@vger.kernel.org>; Wed, 16 Dec 2026 15:19:07 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-02.internal (MEProxy); Wed, 16 Dec 2026 15:19:07 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:message-id:mime-version:reply-to
	:subject:subject:to:to; s=fm1; t=1797452346; x=1797455946; bh=Bo
	YXRWQIPbNTP/NHEvEGskdErEEkvOZXdC2acfPy2GY=; b=ldt6UIWZZdG8+WGqc4
	lN4YKAe9pD1iiytAD2/icuv9fu3NZq69fztanTI32YQEkfkRFNeJi2cmtgv6umht
	67PHLUFn6gby6y7QxwqW9eUccjt07lW2v0DQXQJoA5mlz6unYaSW1lmEinhka/QP
	dWMaVL6cpdGJBU8VKUufTUE95W7nNq0YHjOmwvTx4qTUs2ufE/hd0GAYZ7z/ab/w
	PmvjsAmBnvsZQYCZp4ewl1V0QsscDR7yTNU5CMQbR8nv6BtT2bSGgKRXtbLM8zVr
	BNmJL44jTdSpS93z72I3Ry5qNXZu90GUV0LNDqq+GYnrySm0fPStznbJV76ux2Im
	Oa3Q==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:message-id:mime-version:reply-to:subject
	:subject:to:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
	fm1; t=1797452346; x=1797455946; bh=BoYXRWQIPbNTP/NHEvEGskdErEEk
	vOZXdC2acfPy2GY=; b=pAS49zz2yfQ1W5idtjRWSp7D2TRXzn63SVSEhzetHyM4
	ZmqgrTRljFrBF8WITk5iYNeqM+46khya7jLiQ8c5pUXcioyJa4YnKi0G+Z4yQxG2
	hDxFxeJj/oDW7cubMD0IC1TWfYW3csDR7PlukMNrI7qm5uWtelaF6JkMlWu+gjWS
	fSCR+Vm/Aeewv5rYJaryUpgoeB3UvOlHRmzjlc01jd6IY9yHbUkhZ3StKd+R0z9J
	aD4KhsFr6oCVVTeD78GlHKKCT+gZemiiUZ4eFhswkXtHFUtJNklRLvj6Vxz3CWpK
	JRshPuN510QFxzrtPz3/b/7MxmanUZOOwgY2pRXDSw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797452346; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PGxpbnV4LXNlY3VyaXR5LW1vZHVsZUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:A96JL6utKpjxueUrjZ2PnGsj/sGPiWbsREUkI5j0U7XRgwI
	LgHSl04Uh6o+UVcY2glACtt52igeOAH0nmK2qy2Ed5wRWUx+8L+jYAM9PuZMX4Ys
	DSGMHfF2NSRktadvrOHQucHMGqqqxE4dtEgOKu/KIZfJ+MvLRALhVT8vYuKxTO+a
	LpEfjR1BsVxyoatVDGznygQ67QW1K3EBEp48M6VFZaRG3u48GmPwMWQ0Tfk11Dgu
	lq1/oJ2ZNPjmhzFVQfzIJsDTlo99PLCMDSkWepLVZHKi/NpwUXqz8S9/tvoEE6d1
	N2NBpiSpewdjt6pGLTPWqQWbxF6zw3PzGGjO0Xw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=10;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:RigGJbEVfA7WY7Mi5l0Ijl66ry8XBy5OkglYVpJhJR8=:garPL5mJmyPYUo0rr55A8tdImxe+yDdHVik7xTZJC2g=;
X-ME-Sender: <xms:OvIiayevqHits1mBI8M_CkyVTP1VQYVLHOmlK8OOCHQXr-gXujnGSQ>
    <xme:OvIia3BxshKiTnOnwKiLMXy0xzo6O5Dp5wx6SFp5K0tOgSbzF8IShIe9yp6Rgz5MC
    VvtZSj4kXmGgVn209fzuRmaTR63hzJEjFgXpg6q_gkgDcOa5DaFZ7M>
X-ME-Proxy-Cause: dmFkZTEAr0/yUxzrv13sJpaTLX0js8Rb+wL58G+3xzuVmqQH/JjfdcXrEe8fCdt4oGjDhM
    xuSWtszogdT5Hyq29gCZO9VGpQbebwxgoU/Dxd+KDuAQjfBqIEg5GmVdqjeUTZs9QrUhou
    d2R9gAssbPqSf4Bq5/3bu+TZimnAzAgsMEnrj8lUNsy9eC2fxSideZpqSCCvhdkFGg/1ow
    0Hhs6g/N9Nd0SbC5D4gpIUNlRQHqLV+cGk/mhy8tvuk32D+fR0bNnFQwBAGWUnWbeo5pFl
    X3VK7lVH6JyfFdiHaQbXVt9GhOagHOx19209z5S1QIGAPaVJ/9Oncq1TsStCOIQ65/5wAc
    VgXfVzyFoteokeAvBLr3ffSPY7JHsUmezGnEv8jfeWKk0GhWUjQjTDVZ5ht01UlAddcU8X
    nrLHrIoMO6z939H5o1KrcX4qlFxytQSySSZ08c23p9VDp0SOoY8upSi1MVTqnuQGvl7J6g
    t04hn9pRhUKnMY0AIecdY90+XfL2Hxf2CN8xT39HWwKhUioxmIwVtX20950fD5IcjZdImE
    kHXLDbWqfvoVCHhgKir6ePycFcEBold32cyI+KtjxCk7V6W0bMgJCQplV5iZL/IpbenZ9I
    3ZMBEEmuuaFyaVk8/AAQia6VA47aEMSwdSlCTpmsEiRHoI69am70j9iXgeBw
X-ME-Proxy: <xmx:OvIia4qTy9MkK3xck6Mmzr-5uEDv5wXU_YeyHW4K04RbT2nnG2xmVg>
    <xmx:OvIia3kncMdfwnlHk9Foy3_nupj6km790e6bpW_iQUX3TPvLVbaMoQ>
    <xmx:OvIia4zM_FV4MHD55iPteEEtFdQT1467SSKRLALPr3rdFAmYH1ZQHQ>
    <xmx:OvIia_8g6qyVtMiM7RUGNNzzB8PYYjVzChIJb3Y19M31ISLRo_W3ow>
    <xmx:OvIia8fdqB3C8vzlh-dqklNBN1lBBotSz4cr69rP9KvOw9qE7n7bziHV>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 0DBCFB6006F; Wed, 16 Dec 2026 15:19:06 -0500 (EST)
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
X-ThreadId: AJGi-k0JECuJ
Date: Wed, 16 Dec 2026 15:18:45 -0500
From: "Josef Bacik" <josef@bacik.io>
To: "Micah Morton" <mortonm@chromium.org>
Cc: "Paul Moore" <paul@paul-moore.com>,
 "Alexander Mikhalitsyn" <alex@amutable.com>,
 linux-security-module@vger.kernel.org, linux-kernel@vger.kernel.org
Message-Id: <20261215-b4-safesetid-ids-v1-1-17f381ae737c@bacik.io>
Subject: [PATCH] safesetid: don't print the raw value of a kuid_t
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

The warnings of SafeSetID have the raw values of a kuid_t and a kgid_t,
which only happen to be the ids in the initial user namespace.

Use from_kuid() and from_kgid() instead.  No functional change.

Signed-off-by: Josef Bacik <josef@bacik.io>
---
 security/safesetid/lsm.c        | 16 ++++++++++------
 security/safesetid/securityfs.c |  8 ++++----
 2 files changed, 14 insertions(+), 10 deletions(-)

diff --git a/security/safesetid/lsm.c b/security/safesetid/lsm.c
index d5fb949050dd8..2e52898ce75cd 100644
--- a/security/safesetid/lsm.c
+++ b/security/safesetid/lsm.c
@@ -118,7 +118,7 @@ static int safesetid_security_capable(const struct cred *cred,
 		 * set*uid() (e.g. setting up userns uid mappings).
 		 */
 		pr_warn("Operation requires CAP_SETUID, which is not available to UID %u for operations besides approved set*uid transitions\n",
-			__kuid_val(cred->uid));
+			from_kuid(&init_user_ns, cred->uid));
 		return -EPERM;
 	case CAP_SETGID:
 		/*
@@ -132,7 +132,7 @@ static int safesetid_security_capable(const struct cred *cred,
 		 * set*gid() (e.g. setting up userns gid mappings).
 		 */
 		pr_warn("Operation requires CAP_SETGID, which is not available to GID %u for operations besides approved set*gid transitions\n",
-			__kgid_val(cred->gid));
+			from_kgid(&init_user_ns, cred->gid));
 		return -EPERM;
 	default:
 		/* Error, the only capabilities were checking for is CAP_SETUID/GID */
@@ -171,12 +171,16 @@ static bool id_permitted_for_cred(const struct cred *old, kid_t new_id, enum set
 	if (!permitted) {
 		if (new_type == UID) {
 			pr_warn("UID transition ((%d,%d,%d) -> %d) blocked\n",
-				__kuid_val(old->uid), __kuid_val(old->euid),
-				__kuid_val(old->suid), __kuid_val(new_id.uid));
+				from_kuid(&init_user_ns, old->uid),
+				from_kuid(&init_user_ns, old->euid),
+				from_kuid(&init_user_ns, old->suid),
+				from_kuid(&init_user_ns, new_id.uid));
 		} else if (new_type == GID) {
 			pr_warn("GID transition ((%d,%d,%d) -> %d) blocked\n",
-				__kgid_val(old->gid), __kgid_val(old->egid),
-				__kgid_val(old->sgid), __kgid_val(new_id.gid));
+				from_kgid(&init_user_ns, old->gid),
+				from_kgid(&init_user_ns, old->egid),
+				from_kgid(&init_user_ns, old->sgid),
+				from_kgid(&init_user_ns, new_id.gid));
 		} else /* Error, new_type is an invalid type */
 			return false;
 	}
diff --git a/security/safesetid/securityfs.c b/security/safesetid/securityfs.c
index a71e548065a9d..945ace17e5705 100644
--- a/security/safesetid/securityfs.c
+++ b/security/safesetid/securityfs.c
@@ -105,12 +105,12 @@ static int verify_ruleset(struct setid_ruleset *pol)
 		if (_setid_policy_lookup(pol, rule->dst_id, INVALID_ID) == SIDPOL_DEFAULT) {
 			if (pol->type == UID) {
 				pr_warn("insecure policy detected: uid %d is constrained but transitively unconstrained through uid %d\n",
-					__kuid_val(rule->src_id.uid),
-					__kuid_val(rule->dst_id.uid));
+					from_kuid(&init_user_ns, rule->src_id.uid),
+					from_kuid(&init_user_ns, rule->dst_id.uid));
 			} else if (pol->type == GID) {
 				pr_warn("insecure policy detected: gid %d is constrained but transitively unconstrained through gid %d\n",
-					__kgid_val(rule->src_id.gid),
-					__kgid_val(rule->dst_id.gid));
+					from_kgid(&init_user_ns, rule->src_id.gid),
+					from_kgid(&init_user_ns, rule->dst_id.gid));
 			} else { /* pol->type is an invalid type */
 				res = -EINVAL;
 				return res;
---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261215-b4-safesetid-ids-7c2002b82d2b
