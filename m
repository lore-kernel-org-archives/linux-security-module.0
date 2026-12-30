Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798636756;
	b=TNAuolb4J3QkO9asO2fPzUxCUdwz/bkMHX8otiINHZbngYeqOEtu7FJvw1a7xRSshDsf
	 FE25UtMuEUBHDoHeDPuVhnNfi/qcz6O2Su2lnogg/BN+9lPqXuEgXElszy+mU65/yvjmz
	 Mpp431ud/uxdAEdEvwxtOsQUTSORz57EmcHU+w56fK9GmhkYOsB+e/ctDa/pctlraXEem
	 T1KcaXU0yG1SFiCe+jRx1U9QgCh70QeIItp0useNeSY6I1wqwXYf63+hX4ZFwPFsKrrhx
	 bWM/5lawKLq7dx9Et8oyaITjYbSaHWombAEtbiZgBCT2/ydvmOJ2/hQHdaJRA9BXnfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798636756;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=A/1adu4QO2hKOHrajQ57J19+7FZxSKfHeOPlYjNjgoc=;
	b=t/ueopGHQE5I6cPTMIxR5PFP43wSnFAo+M/fzcasXLv+g0pzzHTOJsnQ2q0owoUOVVT7
	 WYXsAC81SgPkzdXadGxcZeA+nrYyOH8r3Bz7enJYS7oyqsnjin9bqCEkwknU2WkyF+YQA
	 Ki+zhDLhnoMQ5IrV5HTG4bm0gEzSBXpkGH2lmZNjXJEfkeNLtFex57vC118o8U6TkVNpM
	 +10IuUu8eRBhrddZWVFYtPzcUuir5qmlm+l3eI13vjfHlsw+RXHVrzZSZZW1xYb8KCmYT
	 34fI11/dl8FNO/sg82GLzhkCrD0+Z9NXJbtzPfiiI9Qfq6t295C84SDJkhkMMnulvig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=05bG71hk;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 676F8606A686
	for <linux-security-module@vger.kernel.org>; Wed, 30 Dec 2026 13:19:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 676F8606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=05bG71hk
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f76bb5e893so61497035ad.2
        for <linux-security-module@vger.kernel.org>; Wed, 30 Dec 2026 05:19:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798636756; x=1799241556; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A/1adu4QO2hKOHrajQ57J19+7FZxSKfHeOPlYjNjgoc=;
        b=05bG71hk5Q9P2OXEMmjU5T0z1mdXq5EmYPowWYkVF1O9qP3UqVGqK4+0jxRTdFZor9
         iK7fJhG1nVlPvlctUMVPBJbGHDejqiG9MxIXXOq2owKaBTDvHyHGEIH0w0+5IGtlo7xT
         CozK5lZh2/eBbzS2/d0Q+v5ZAk+ty2Su32HFhrHd/sxQWpNUHOzAjkvoU37Rf8hH21GS
         vX7M1Zr995fMs+cxMZgiXQHLJbwEa4aZdUii2F5Io9E8ayDuF9y0in/kM2I33fahAho6
         /YWkIuVcL4r+iKgV6DRa5AxFptf9VEp1gd4BICSXGu9LQ3gVLGpflfvBQ6sD0Bt+LiAA
         tRrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798636756; x=1799241556;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=A/1adu4QO2hKOHrajQ57J19+7FZxSKfHeOPlYjNjgoc=;
        b=WJQRF/le9r8lbTtBVTapmAYWCtLtn7ylScoIH5vPYZQNHPSpemQdoYuyBqLlwpgvjs
         DhVcjZgSdeFjFj1HH83J8VRNJVbduELk8H2xU7d0a0RualmciUMKkEr5yqUpu1YH0z0p
         guih26tH1S+mCFC66K7b2F4HRdk+Nm27qEqvGTlsXdOPT0Kxo9/DuC4hhvcl7wFQ1kCJ
         MnxRzdog7m6QolZgvw9SaxHQyQVijJJW/FHrrc4o+QKH5wBulYhhyMInFwQUAf+Ot6ul
         TEszZV0FeshDlGqpIdHX6axRABQhm4iGTVM5ag5Ot0PBT1MLYETByDtGAZtd+TU4bvVG
         1MRQ==
X-Forwarded-Encrypted: i=1; AL+hErHSNM5t3Gm6M16HddWtMHpYpUVxokLzAVih2DzJh68s9b+t2eQRMrpG0m4T4UkzVS+RL2cDo9EUbGy1wYPS7XaDU2WMIDM=@vger.kernel.org
X-Gm-Message-State: AB4q+uG2r0a/u3fnuEjIuh42ieOufoXhd1mEdU3ruo5yTgCdhF8I8tca
	mmZBbekCau/2Tu8eYz6YX1Uf0nrYrhGp63CKMp93wpldvfcLFvjxK69UfvKjHP5U
X-Gm-Gg: AZFdTZdQmN/NFnGzSVriAf1FXNF5C6zOIOsFO3rOwWXeKMDoPgSy/orv+cA6596SV5w
	oYrctcEH5NbUAsop5TMs8icMBRicHrXw8xOVfLQCoFJwjbRPhFitZ7YBomwGI4I3FJZeQt3aN4X
	OeiqKWqoLDjcG5DACxTeMUSJF/3+JqjPI5s63v4wLgsVLfQZn17vW2bbsOKsCL2NZ3Ev3Tmwio5
	E9AnL+Bk64dfFD326NZUmh82uqrQYQsWaK3eXNyh0mvCfA5/yod2GJjeBzMvEDbj4WpJefdXP3G
	M7UqvHIGqu0IdX2pU5ynI35Fy+nwCSTJ2KWDVs56z0PGgQMR+zuKHxMyB0zNx0YEWkWW/6Sz3rn
	6egjVyh/y4Ic0NNX6GOSGblcOR4/orGExdgzTURsXQfvW/RdEkeRp3TRLtVAU3Hr8ZFbK/VBhCB
	ZgNRGS4wOyEh8hO6xWoe/A43Pee5PAkKeNIesFdDTrzGyAgwRfWemby4Pl8Tk9p+uhGwDfcG6tA
	JlCEIOrWZWiAmlCL7QPzS0z8KCCI/AoM4+9n0Hi0/4+1yNsrw6Z33WdN16/sfS0Fh6251UcAiZ5
	DNPc/gpY+ammTxbzUkELH4wcgMy87h64xGgh3BY0GkVOhagKuGlhZq12jyKg+N5FjV02JP5Ky9O
	P0TDN1xnAjOdokDTpt1FRR/7VljYqutgICLX0Zw3y0JwSAUSc7UAbFfj/SAE2P/VAs9T/urWSTF
	X63IagB+7J5/sN6aJ+7f6E+2FM
X-Received: by 2002:a17:902:f789:b0:2e9:9522:ed3a with SMTP id d9443c01a7336-2f772325c26mr211709235ad.22.1798636755676;
        Wed, 30 Dec 2026 05:19:15 -0800 (PST)
Received: from localhost.itotolink.net ([42.117.110.163])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f598647f55sm221730825ad.72.2026.12.30.05.19.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 05:19:15 -0800 (PST)
From: Lee Seong Hyeon <ihopenre@gmail.com>
To: dhowells@redhat.com,
	jarkko@kernel.org
Cc: paul@paul-moore.com,
	jmorris@namei.org,
	serge@hallyn.com,
	keyrings@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 1/2] KEYS: limit the number of links a nested keyring search looks at
Date: Wed, 30 Dec 2026 20:17:42 +0700
Message-ID: <20261230131743.1916-2-ihopenre@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261230131743.1916-1-ihopenre@gmail.com>
References: <20261230131743.1916-1-ihopenre@gmail.com>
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

search_keyring_tree() limits how deep a search goes, but not how much work
it does. A keyring that is linked from several parents is searched again
through each of them, so the work can grow exponentially with the depth.
The search runs under rcu_read_lock() and does not check for signals.

An unprivileged user can build such a tree within the default key quota.
On 7.4.0+ in a VM with 2 vCPUs, a single request_key() call then ran for
about 25 s and triggered an RCU stall warning. The task ignored SIGKILL,
and another task bound to the same CPU did not run until the search ended.

Count the links that the search looks at and fail it with -ELOOP after
2^18 of them. Count links to revoked keyrings and to keyrings without
search permission as well, and all keys in a keyring if the key type needs
an iterative search. Skipping those is cheap, but it can be repeated just
as often.

Let all keyrings searched by one search_process_keyrings_rcu() call share
the limit. Report -ELOOP from there even if another keyring was searched
without finding a match. Otherwise request_key() would treat the key as
missing and go on to construct a new one.

keyring_detect_cycle() uses the same search, so linking a keyring whose
own tree exceeds the limit now fails with -ELOOP. In a tree over the
limit, a key may not be found even though it is linked. Reaching 2^18
links without linking keyrings repeatedly takes far more keys than the
default quota of 200 allows a non-root user.

With this change the call above returns -ELOOP within 10 ms.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Lee Seong Hyeon <ihopenre@gmail.com>
---
 security/keys/internal.h     |  2 ++
 security/keys/keyring.c      | 15 +++++++++++++++
 security/keys/process_keys.c |  6 ++++++
 3 files changed, 23 insertions(+)

diff --git a/security/keys/internal.h b/security/keys/internal.h
index 4cf6b8070..b29c56527 100644
--- a/security/keys/internal.h
+++ b/security/keys/internal.h
@@ -134,6 +134,8 @@ struct keyring_search_context {
 
 	/* Internal stuff */
 	int			skipped_ret;
+	unsigned int		nr_visited;	/* Links charged to this search */
+	bool			too_many;	/* Search was cut short */
 	bool			possessed;
 	key_ref_t		result;
 	time64_t		now;
diff --git a/security/keys/keyring.c b/security/keys/keyring.c
index 5080047ae..d45c207db 100644
--- a/security/keys/keyring.c
+++ b/security/keys/keyring.c
@@ -31,6 +31,12 @@
  */
 #define KEYRING_SEARCH_MAX_DEPTH 6
 
+/*
+ * A keyring can be reached through many paths, so the depth limit alone does
+ * not bound the search.  Bound the number of links it looks at as well.
+ */
+#define KEYRING_SEARCH_MAX_VISITS (1U << 18)
+
 /*
  * Keyrings are inserted at the head of @list, other keys at the tail, so
  * recursive search can stop at the first non-keyring.
@@ -621,6 +627,7 @@ static int search_keyring(struct key *keyring, struct keyring_search_context *ct
 		return ctx->iterator(key, ctx);
 	}
 
+	ctx->nr_visited += keyring_nr_links(keyring);
 	return keyring_iterate(keyring, ctx->iterator, ctx);
 }
 
@@ -659,6 +666,14 @@ static int search_keyring_tree(struct key *keyring,
 			return -ELOOP;
 		}
 
+		/* Charge for keyrings that get skipped below, too. */
+		if (ctx->nr_visited >= KEYRING_SEARCH_MAX_VISITS) {
+			ctx->too_many = true;
+			ctx->result = ERR_PTR(-ELOOP);
+			return -ELOOP;
+		}
+		ctx->nr_visited++;
+
 		if (!(ctx->flags & KEYRING_SEARCH_NO_CHECK_PERM) &&
 		    key_task_permission(make_key_ref(key, ctx->possessed),
 					ctx->cred, KEY_NEED_SEARCH) < 0)
diff --git a/security/keys/process_keys.c b/security/keys/process_keys.c
index c878a5f8d..1e62078ae 100644
--- a/security/keys/process_keys.c
+++ b/security/keys/process_keys.c
@@ -526,6 +526,10 @@ key_ref_t search_process_keyrings_rcu(struct keyring_search_context *ctx)
 	struct request_key_auth *rka;
 	key_ref_t key_ref, ret = ERR_PTR(-EACCES), err;
 
+	/* all the keyrings searched below share one limit */
+	ctx->nr_visited = 0;
+	ctx->too_many = false;
+
 	key_ref = search_cred_keyrings_rcu(ctx);
 	if (!IS_ERR(key_ref))
 		goto found;
@@ -557,6 +561,8 @@ key_ref_t search_process_keyrings_rcu(struct keyring_search_context *ctx)
 	/* no key - decide on the error we're going to go for */
 	if (err == ERR_PTR(-ENOKEY) || ret == ERR_PTR(-ENOKEY))
 		key_ref = ERR_PTR(-ENOKEY);
+	else if (ctx->too_many)
+		key_ref = ERR_PTR(-ELOOP);
 	else if (err == ERR_PTR(-EACCES))
 		key_ref = ret;
 	else
-- 
2.53.0

