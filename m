Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797769841;
	b=RoMIul6QWSsGXNDimkczrydXAtX4QHxkaAa2I0iFSF5ejME8Asg/M63yhfeYGBuqLS78
	 yObSlpK3zmvBTFeg1CUEKJjhdplzGJWiS6qPXrpB76rRdY5xTPwqOy7Rz9tyr8cFpufRM
	 0ih/tI3ld5DquWRu6PHSRKryQhzlTFmJz0R8Hq76f6SzijxmfUbBVMZ9ZcJw/YUNHbQlw
	 JStEk+EC1N39npUbPC/u3JDE2cW4QqpRoGuRkBFC1C32INXfy3ghlCDPXQVpVylFg0B5N
	 yJmbgvH/aoAfxTssM4NqcEnf0McQI3xblOO0gQgcnGScVuw7ef6jQCMsZ8hg9SC5X5g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797769841;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:From:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type;
	bh=l0T7QBpYpj+1TvXoZ21gD3Zs6VQMHVz7o3AmJ0VyaO0=;
	b=xhLQWef6ZEYOPgJRwg9LthoFZNLX4SwUPncQM4XnUCmF4oqPyHc5QR+I8gUU90RWr+f+
	 uvJaXP5Do9WVQvovXf8VCReRNVk/zb75L+rrKxzlBds6Yntnxysaaoz6Y46EpmWxl4pnX
	 2X78uRmKjzKf16/Tp8kZXSg2zknKgggreuoATfxwHF7MmvUgXjKk8yylaQeYN+0FJNMRG
	 3lwkFEZnRcUH71U9EtifSJOWRKDNwtPrmG/oTTIaIyydyqRNcKgU4Q0yGby4ejrpdwy12
	 l7KBedplf9Gf559VHyclUob6oGtiC+pjQ201hLwgbuWRYjQat1q5T0sfd6RI/TF4FZg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a+08+bSN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31090606A325
	for <linux-security-module@vger.kernel.org>; Sun, 20 Dec 2026 12:30:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31090606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a+08+bSN
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38a1c3c51bfso5382425eec.1
        for <linux-security-module@vger.kernel.org>; Sun, 20 Dec 2026 04:30:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797769840; cv=none;
        d=google.com; s=arc-20260327;
        b=DIhi619Vg89TNAlPC2v/qLC5PLT//i98htHJx0vDkTxF9R2cT7O0upMiBDt1dLN8Ol
         6vC1hcaaHSr8MAM/9vqFRgUfGH6RBJE86MqNoMFvC4x/IjPiQqlFVO+0aUlrnGksv40r
         Yry6bs2SDsp9AImNwUUcypXyNzqfmbhcivfu3HgHTsmXXxKzYWCn3yIDLNWViJpCf49y
         m1hgIFgP2F3LbZwYgSG/WxuoBBnbaeL8BCQM/Zn9DMmp2Sf2dLJKW3b7y3XxknXyjz7d
         f0jaCqVj/XdgYetEu3ySW1bgbO8LXYzJpmmsUvZCzQKbDeL3x5iCiXk/XhBp7cNaOm7C
         1Jsg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=l0T7QBpYpj+1TvXoZ21gD3Zs6VQMHVz7o3AmJ0VyaO0=;
        fh=JKwPCuYpQ0CUJChYrY/orERgfFDtHYiexo+YaA693TM=;
        b=gXPtEgZACjrSsvQKlP8wYllRq+iIu8i7qmk+KC9yjfDS2/6mWaoRoXgDwZoENhaat3
         OVO1A6X/O1bdEbrjviB/Y1irwmE4XLssyO4Djwnxw+cwAqyJoPQboLb9SBbpNfo/17hS
         pGskLCJS6q0u5gQVD5/k0oasg/KtcjzINvwWU+A79Dkl3VC7XIB2sD3oEHTDMahqLu/V
         QeOwLUJwFrsSK54fi2SGgXlBJZFnayKBO8bYhB6AzFgyvo+FLwFTb6oHV/mrnXvWOY9p
         hKctGwg7pWvVvLsMBL0OqR1hClSOaiu6OKhDPD+sx/Qyu8CdLg4wnrTMjmA/0/ui5s6u
         Tuag==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797769840; x=1798374640; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=l0T7QBpYpj+1TvXoZ21gD3Zs6VQMHVz7o3AmJ0VyaO0=;
        b=a+08+bSNt6zZCa/xDl39espDn6YL3xExUkAEW84LHSIVtwRyb6ln72bOdx/sOaCUFE
         UttZ73fYzVwnVXb8xmg0nq4OORzmnFu0eoWQO3P+2G9qb3MPwa7m3SktGG6/6dX4xhK3
         RtRNJbXIyDpzDUkh24nfvBfE4nhqOqAFOPHafUhOs9n+c6zglxhFmP6N8phvUXRN+7jS
         bqzUz7zRZzoD4oD0R8Zc5L0Rj/S9dhvTq/aW8ZBRpzUyl40xhY7c6xyKpGX8py/ghKjA
         3IXTILlg6mSiAP/9nX9ayTv3JFP5lBhoejK4PJxE6K7Lrxxi7Lc6gG5pYdlCc1b0j+9A
         tuVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797769840; x=1798374640;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=l0T7QBpYpj+1TvXoZ21gD3Zs6VQMHVz7o3AmJ0VyaO0=;
        b=gVxVw04P4lbCCIrzZ5o6ANBfglEuZurK7WNmjBCmMjuWvqKRdUQXvdMKEWmvP4QuH+
         anI8GRnMx4d5DmZGRu8VC9IXGF5vzQO258fKbCvlFJGH/MlfzF3vV0DJRg589TEkuTyF
         ZeTmZu/JV8O5P8TNLQlYmfLnSGbVjbkUY44p0dlAGLJ7SrHLl2KO2HzEkWjo50sloFr7
         JkFbf0DfGa8nMXxJjZGBa2ESL9ZaZ9wsFKNSWId1F3Xwg+jalvMMXXijSWRAVoRJon+w
         +dk1WgLDGE8y4VbNSAZBy7rrpkzno202DT+LGmMY1xmwtLK1McC2QqeDqAskXR3bnElG
         uZmw==
X-Forwarded-Encrypted: i=1; AL+hErGHGUSUn1sa+EbzipUv+HbNG/niLsD8MkKdOQGHoHLhQ3BRFjlbP9xp2Re0NXMICSiR1hoBRPwmB+6Yk9C0FXdpA0tUJFk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGL7yr96gn47dzxXEpMNoYPqwj6kt01kHBO2MNh4jc9xumGK5Qp
	smpUHoYpvd0NaTI2sj1s7MMV6QC2HTJwvPR8FrF4kG07Ep1wEwiCXDWYg1l6ytP/zleG5Nppn0V
	xk8kQqFiXnbMZKaSpY020Ozi0c1p1s0P+mWu3vQOVzA==
X-Gm-Gg: AZFdTZc059/xH1fAPjCAgf07UFLdKnQMiYtkt7glesAZXYxezXTIajbKOFeKxptt9PU
	QEW9wqmQ0H9FKuno9TtKdsRScAu3PxSU+Pwu5PqN9+95aL/xH2kDD1Wc6pxET4XLgBcmDtFgB8l
	2iHyVq08FpBawcPZOJQCUP15Ffe+iNZLTv/Q6p5ZTeIaN/M3QYUdDoOO1D5U13VPSbMx4nS8GVS
	36G0YzLiH21opha7iCo1zA1qOSiv7mGWkmHIlabKjLFPMEBqMYvNdnxmy5KbqTD/BvXcGA5LchB
	3rp6uMw9l1Cy4ijRlpathEUsQyG70VM67DMmq+5+Z0vGfaKQyAYWS74Po5MzBUWQ9SyxJrTG1yO
	FvwnHtdtn6NuPkAezuCN3o0KC6JUXwHSRqAf9wW+uQI7zATlasO0zr73+6vic74yDSmJcox2VFJ
	RpY/VXkUmnVkPSGCpKOk58VPv1Euu0pfRT5XfSaQ==
X-Received: by 2002:a05:7300:f187:b0:386:ad86:21a9 with SMTP id
 5a478bee46e88-38a9d016501mr6190275eec.13.1797769839959; Sun, 20 Dec 2026
 04:30:39 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 20 Dec 2026 06:30:37 -0600
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 20 Dec 2026 12:29:57 +0000
From: =?UTF-8?B?5YiY5Y2a5a+S?= <p4nda0223@gmail.com>
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sun, 20 Dec 2026 06:30:37 -0600
X-Gm-Features: Aa3M54oNCEL4hUSu1chDzp6CnmXsbGYGQaOUiGNGpeNpZ6ZKqjmWNWMBbhnAq44
Message-ID: <CALBkoDZ1yXaHz7azYeA86N6KUeby7Cixj8nqNw3SjXBm48Lf=A@mail.gmail.com>
Subject: [RFC PATCH] smack: take the socket lock in netlabel paths
To: Casey Schaufler <casey@schaufler-ca.com>
Cc: Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>, serge@hallyn.com, 
	Eric Dumazet <edumazet@google.com>, linux-security-module@vger.kernel.org, 
	netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

From: BohanLiu <p4nda0223@gmail.com>

smack_netlbl_add() and smack_netlbl_delete() replace and kfree_rcu()
inet->inet_opt while holding only bh_lock_sock_nested(sk) (i.e.
sk->sk_lock.slock).  do_ip_setsockopt(IP_OPTIONS) guards the same
pointer with lock_sock(), which sets sk_lock.owned = 1 and releases
slock, so the two paths are not mutually exclusive.  A concurrent
connect()/sendmsg() hitting a host-labeled entry (or fsetxattr of
security.SMACK64IPOUT) can read the same old ip_options_rcu pointer
that setsockopt(IP_OPTIONS) is replacing, and both paths end up calling
kfree_rcu() on it, causing a double free in kmalloc-64/96.

Two details hid this from lock debugging:
  - lockdep_sock_is_held() ORs sk_lock and sk_lock.slock, so
    netlbl_sk_lock_check() does not reject slock-only callers;
  - cipso_v4_delopt() hardcodes 1 as the rcu_dereference_protected()
    condition.

smk_ipv4_check() calls smack_netlbl_delete() under rcu_read_lock(),
which is why the slock-only pattern was used.  Hoist the delete call
out of the RCU read-side critical section (no RCU-protected pointer is
referenced after rcu_read_unlock()) and take lock_sock() in both
smack_netlbl_add() and smack_netlbl_delete(), matching what SELinux
does in selinux_netlbl_socket_connect().  Also re-check and clear
ssp->smk_state while holding lock_sock() in smack_netlbl_delete() to
avoid racing with smack_netlbl_add() or another delete call.

All callers (smack_socket_post_create(), smack_inode_setsecurity() for
XATTR_SMACK_IPOUT, smack_socket_connect(), and smack_socket_sendmsg())
run in process context before the protocol layer acquires the socket
lock; sock_create_lite() leaves sock->sk NULL and returns early.

Fixes: a2af03188507 ("Smack: Set socket labels only once")
Cc: stable@vger.kernel.org
Signed-off-by: BohanLiu <p4nda0223@gmail.com>
---
Note: Verified against commit 015013480 with git apply --check and
scripts/checkpatch.pl --strict.  Compile and runtime testing of this
patched build (e.g. KASAN + LOCKDEP + PROVE_RCU + DEBUG_ATOMIC_SLEEP)
has NOT yet been performed; hence marked RFC.

Details and reproducers have been sent separately to the maintainers
and security@kernel.org per Documentation/process/security-bugs.rst.

 security/smack/smack_lsm.c | 35 ++++++++++++++++++++---------------
 1 file changed, 20 insertions(+), 15 deletions(-)

diff --git a/security/smack/smack_lsm.c b/security/smack/smack_lsm.c
--- a/security/smack/smack_lsm.c
+++ b/security/smack/smack_lsm.c
@@ -2629,8 +2629,7 @@
 	struct smack_known *skp = ssp->smk_out;
 	int rc;

-	local_bh_disable();
-	bh_lock_sock_nested(sk);
+	lock_sock(sk);

 	rc = netlbl_sock_setattr(sk, sk->sk_family, &skp->smk_netlabel,
 				 netlbl_sk_lock_check(sk));
@@ -2644,8 +2643,7 @@
 		break;
 	}

-	bh_unlock_sock(sk);
-	local_bh_enable();
+	release_sock(sk);

 	return rc;
 }
@@ -2659,7 +2657,7 @@
 static int smack_netlbl_delete(struct sock *sk)
 {
 	struct socket_smack *ssp = smack_sock(sk);
-	int rc;
+	int rc = 0;

 	/*
 	 * Take the label off the socket if one is set.
@@ -2667,15 +2665,14 @@
 	if (ssp->smk_state != SMK_NETLBL_LABELED)
 		return 0;

-	local_bh_disable();
-	bh_lock_sock_nested(sk);
-	rc = netlbl_sock_delattr(sk);
-	bh_unlock_sock(sk);
-	local_bh_enable();
-	if (rc)
-		return rc;
-	ssp->smk_state = SMK_NETLBL_UNLABELED;
-	return 0;
+	lock_sock(sk);
+	if (ssp->smk_state == SMK_NETLBL_LABELED) {
+		rc = netlbl_sock_delattr(sk);
+		if (!rc)
+			ssp->smk_state = SMK_NETLBL_UNLABELED;
+	}
+	release_sock(sk);
+	return rc;
 }

 /**
@@ -2696,6 +2693,7 @@
 	struct smack_known *hkp;
 	struct socket_smack *ssp = smack_sock(sk);
 	struct smk_audit_info ad;
+	bool clear = false;

 	rcu_read_lock();
 	hkp = smack_ipv4host_label(sap);
@@ -2715,9 +2713,16 @@
 		 * Clear the socket netlabel if it's set.
 		 */
 		if (!rc)
-			rc = smack_netlbl_delete(sk);
+			clear = true;
 	}
 	rcu_read_unlock();
+
+	/*
+	 * smack_netlbl_delete() takes the socket lock and may sleep, so it
+	 * must not be called under rcu_read_lock().
+	 */
+	if (clear)
+		rc = smack_netlbl_delete(sk);

 	return rc;
 }
