Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798561963;
	b=gk+QnoiAHTMrF/y1/O2oL7b5btewZ5LrI9/1tAWBq3IAPkLcCcgYY7p3ZabNDl85SsPR
	 c2ritWa21bwhfZM5EyJ9I1D9ioS5udfgZ/3EpeanTn5CYz5GXH30/hjTRvugn1i6rWZXz
	 lYybzWDSL71u146CucaqFaE9At0JK8MT0QLwMCetiB9xcc7KzFRCI79ZwdJX4eE0HeeIK
	 QvED6vQozKyIZDUZzbTgbBZNK3sYU7EQ7p4pmlMkV7clvyd2lx+qUvwJU1cwVPiNV0DQ3
	 6mlIJJHNs90UV1Wsy/W1pLaqY+4g6/yMfPXqiAdS6cMIDj1t7krzFfTa30Qigx7rhZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561963;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WwPmsNxl2eIIZ8OEk5YwvDb/WMvgip7s33mpXrDDbqU=;
	b=jTzAG7uZ1AvwEtdauLVZVRaWf8GKkjL1xUqS5qp5QZdl2egMYrXoLPsVS8+L1PlbboV1
	 R/xAbikKmC/th86DJTlOfBW+M5/niDDM250Ru0m44ISYtJhdtBMelNA2M4Vgz9bbwzAJY
	 24Y86s99miMS4QQIChgEk3qGx5cW5OirTeb/meI8vFKFzy+GhUQiWXe6qF4oOG1u3/Wpi
	 7VAOynsoFYOuZjzfxDdcXKtPzRHGhLVPvaWtELbvhyBNTGnYEVUwARvfPEHu1+NpUWUeA
	 i+gFqXLNs+YPLcxjBw/YToUKkKdRaDc7LQ/aIqfoJFs/jTEBqNcYxQNC3QvvoY41lFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sMv5ZVMO;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83329606A335
	for <linux-security-module@vger.kernel.org>; Tue, 29 Dec 2026 16:32:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83329606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sMv5ZVMO
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b9c0600071so4180412a91.1
        for <linux-security-module@vger.kernel.org>; Tue, 29 Dec 2026 08:32:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798561962; x=1799166762; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WwPmsNxl2eIIZ8OEk5YwvDb/WMvgip7s33mpXrDDbqU=;
        b=sMv5ZVMOi3TMXYTH9eXENgsf22D1tfxTqs3ptBl8v/y96abqjK+gw8qHq393hdhKpR
         yvrgcI6MhsMxpc+bfPGpbHXDfAgMFfTPZQ0EOWJZAHYSQdS7jGE2v0km2cinyvA/0z/U
         ePGrl1zklbdVrkZ3F6tUEXLMmKyxT+uLj+ky1MCEqEPSzRUNM/NWJmvefEyXYOWyLwUs
         hQm8+wAj8iBhvAhl5aVtBJr0Pe3SsBiOCA1NJ7l26GmQmwjoxtJ+4o33MtLvmtwTC1D/
         ACdsnDgXR1YoHfYpnUTpgwnwOnorJv7LPl5/JJLTVelZ6MNRIiA9Bq8xUnJG4hqxtajR
         qwnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798561962; x=1799166762;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WwPmsNxl2eIIZ8OEk5YwvDb/WMvgip7s33mpXrDDbqU=;
        b=k+SacUz7ZVBmCXn1wAQ4hs5EmRR/ltSjshU7SEMwxU08oHT1aGSRx5ehzCginx4txa
         N5v3uaZEm1n3l1amohDszUmPJtX9/jhgxivUeM64TpFFgl6IjDTHfiEdsyuvHWasKE6S
         twJN4Oy/IO0fK+fH8sk7PwcRk7bvCvSwa9/oTp2pMBrqx8iC//j3UmAWbEtCGjqdhrWD
         9YzZ+h0thZtiseg+eO0VKJdMtLZVAP5xD5cHlJf5XmTdZ9nGMV+q39mO9gvM9DiXC2UN
         KxZkYIzQ9nl8HHMx0WZBRYG2mJQEWDGpl8EV3tehk2xcHElWbdHUROMniBBmbwKvOcs7
         HpTg==
X-Forwarded-Encrypted: i=1; AL+hErG7Pc8ZZOzXpLNaY2LXwXdvtnHnPqAmr9mu9k61x/6yEZI1UOmbRbIDTGeNUFy8sEqwBFZRwL7Fn6aGTp7FikbeO5DIDPQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFDGn/jbFECfSsHb7mibb09yK2p4zswkRq3i5WFdSuwtS1MEAiC
	TXc7SP5E0eX2WZUiZInNhtjG1nO9snGzy1nE3WDU1UP2k44Pkb/0hhvE
X-Gm-Gg: AZFdTZfswCz0SFwgc9rYY0LLLK829ZIZhWw68pS7ycBcvUqQ0KWSPL9eXGylzfbHFQZ
	kfxgfaiOlXJXYgZs21S5dEUrTZGhR+WBb8qyb/Wy2AVblcuRSeoLPTGZZxFeBJo8bUlP4RU52A0
	rWFLbNVojtmT4q7VCz8zsoQnsdIW9bXt9jSxrWcGCstg3aLv8lQGLjoIGUDxnb34WbsclyAYttE
	Q8mhCjN5nmBefcizcdyuq3EAE88IJFnLj0tyx12QZxoHhjwgkXhfxZTuZuZUOh5JutZG3pYR4v7
	UkOvJxNHndVUyTuXEz9pK0y71JWDVP+Meaa27Wuz+vqJTxN2r7WJtGwOuCFI8DZxh9I48l2EA/p
	mtZtnnsIfE/Ir2EjsOGZOrMa2+/n85Vc+TdkOqWoEMSTXmm0fOOz401xoxyVpO0wkpwY+nS5LVM
	bNqXRE0HM8H2SqNro3SYvCrl3fdhHLKItvht3p2EgsaTuliR+Wu2t7hDUL2FTFQTwJLWBwUCofd
	+oL7ujYRxRgLG9iUCWa5OgRXr7qWq/IO4/Db2GMHROWHCWRya05JG7YO4maCIJhXTmeYGoLhJ5N
	yr+MzePi7isa/kRrsoB6tLlhCaw86FJx3+Sle5w80Xthg0ck9+aNLvuP8Wn9nyKMT5uUKIfPPGB
	saCsBeqfEkrwchMUitEqhxkP8XU161Zo2/Cy2wvtlcYaIpPCDDX3poFtvxcpOcSzRzFX1WZA6cG
	+q
X-Received: by 2002:a17:90b:39cf:b0:3b9:b4a2:3cb4 with SMTP id 98e67ed59e1d1-3bbbb6b5678mr20234084a91.27.1798561961798;
        Tue, 29 Dec 2026 08:32:41 -0800 (PST)
Received: from fedora (n49-177-87-40.rdl1.qld.optusnet.com.au. [49.177.87.40])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcb91874e2sm5184322a91.7.2026.12.29.08.32.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 08:32:41 -0800 (PST)
From: Ronnie Sahlberg <ronniesahlberg@gmail.com>
To: linux-nfs@vger.kernel.org
Cc: Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>,
	Paul Moore <paul@paul-moore.com>,
	selinux@vger.kernel.org,
	linux-security-module@vger.kernel.org
Subject: [PATCH 02/14] SUNRPC: Only accept an RPCSEC_GSS handle with the version it was set up with
Date: Wed, 30 Dec 2026 02:32:10 +1000
Message-ID: <20261229163222.2650404-3-ronniesahlberg@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261229163222.2650404-1-ronniesahlberg@gmail.com>
References: <20261229163222.2650404-1-ronniesahlberg@gmail.com>
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

RFC 7861, Section 2.2 says a context must only be used with the
RPCSEC_GSS version it was set up with. The server only refused v3 child
handles used with version 1.

The upcall that creates a context does not know the version of the INIT,
so note it in the rsc when the INIT completes. Refuse a handle used with
the other version with RPCSEC_GSS_CREDPROBLEM.

The Linux NFS client uses version 1 throughout and is not affected.

Signed-off-by: Ronnie Sahlberg <ronniesahlberg@gmail.com>
---
 net/sunrpc/auth_gss/svcauth_gss.c | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/net/sunrpc/auth_gss/svcauth_gss.c b/net/sunrpc/auth_gss/svcauth_gss.c
index fb8207324b1d..418bbfffa20a 100644
--- a/net/sunrpc/auth_gss/svcauth_gss.c
+++ b/net/sunrpc/auth_gss/svcauth_gss.c
@@ -389,6 +389,7 @@ struct rsc {
 	struct gss_ctx		*mechctx;	/* the parent's, for a child */
 	struct rsc		*parent;	/* NULL unless a v3 child */
 	atomic_t		nchildren;	/* for a parent: children alive */
+	bool			gss3;		/* set up with version 3 */
 	struct rcu_head		rcu_head;
 };
 
@@ -462,6 +463,7 @@ rsc_init(struct cache_head *cnew, struct cache_head *ctmp)
 	new->mechctx = NULL;
 	new->parent = NULL;
 	atomic_set(&new->nchildren, 0);
+	new->gss3 = false;
 	init_svc_cred(&new->cred);
 }
 
@@ -475,6 +477,7 @@ update_rsc(struct cache_head *cnew, struct cache_head *ctmp)
 	tmp->mechctx = NULL;
 	new->parent = tmp->parent;
 	tmp->parent = NULL;
+	new->gss3 = tmp->gss3;
 	memset(&new->seqdata, 0, sizeof(new->seqdata));
 	spin_lock_init(&new->seqdata.sd_lock);
 	new->cred = tmp->cred;
@@ -1132,6 +1135,7 @@ svcauth_gss_proc_init_verf(struct cache_detail *cd, struct svc_rqst *rqstp,
 			   struct xdr_netobj *out_handle, int *major_status,
 			   u32 seq_num)
 {
+	struct gss_svc_data *svcdata = rqstp->rq_auth_data;
 	struct xdr_stream *xdr = &rqstp->rq_res_stream;
 	struct rsc *rsci;
 	bool rc;
@@ -1144,6 +1148,10 @@ svcauth_gss_proc_init_verf(struct cache_detail *cd, struct svc_rqst *rqstp,
 		goto null_verifier;
 	}
 
+	/* RFC 7861, 2.2: note the version, which the upcall does not know */
+	if (svcdata->clcred.gc_v == RPC_GSS_VERSION_3)
+		WRITE_ONCE(rsci->gss3, true);
+
 	rc = svcauth_gss_encode_verf(rqstp, rsci->mechctx, seq_num);
 	cache_put(&rsci->h, cd);
 	return rc;
@@ -1861,6 +1869,7 @@ static int gss3_create_child(struct cache_detail *cd, struct rsc *parent,
 	memset(&rsci, 0, sizeof(rsci));
 	cache_get(&parent->h);
 	rsci.parent = parent;
+	rsci.gss3 = true;
 	rsci.mechctx = parent->mechctx;
 
 	status = -ENOMEM;
@@ -2191,6 +2200,7 @@ svcauth_gss_accept(struct svc_rqst *rqstp)
 	struct rpc_gss_wire_cred *gc;
 	struct rsc	*rsci = NULL;
 	int		ret;
+	bool		v3;
 	struct sunrpc_net *sn = net_generic(SVC_NET(rqstp), sunrpc_net_id);
 
 	rqstp->rq_auth_stat = rpc_autherr_failed;
@@ -2238,8 +2248,9 @@ svcauth_gss_accept(struct svc_rqst *rqstp)
 		rsci = gss_svc_searchbyctx(sn->rsc_cache, &gc->gc_ctx);
 		if (!rsci)
 			goto auth_err;
-		/* A v3 child handle is not valid with an older version. */
-		if (rsci->parent && gc->gc_v != RPC_GSS_VERSION_3)
+		/* RFC 7861, 2.2: only valid with the version it was set up with */
+		v3 = gc->gc_v == RPC_GSS_VERSION_3;
+		if (READ_ONCE(rsci->gss3) != v3)
 			goto auth_err;
 		switch (svcauth_gss_verify_header(rqstp, rsci, rpcstart, gc)) {
 		case SVC_OK:
-- 
2.56.0

