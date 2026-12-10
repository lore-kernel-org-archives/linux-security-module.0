Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.145.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796866255;
	b=BXdC0cttX0wZ2Zb6FIecXWJyiU3FzmHcWdsllrU546fEc/knERsAJCeOUQ47up5PP1kB
	 J7lmbSJDREqb3OsXY+VLqOrpVJ4UUFDIYdllX0gQi4uF3pVUOrP4SHgNdtN5cNMgo5r4e
	 hf2fweY4hf49gqF/3sV3m9XMZt3p5IhErctAV82SpM+s+jskVBlVsdPfJv0YbX9HSQUWw
	 Q0b+aDHj9tyHvqWbhuXBSiR2zEVIIAa6Dx7TBNBUCqzyHWScexmuNTzlk88idhTSPq5wN
	 9/UDwT5z0CiDX24ymZnW4njetM3ZCXHVcEqXGkINiSEfBK1umddF3XUqF6f29hHT1WA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796866255;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-ThriftRelayHost:Received:From:To:CC:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version;
	bh=pukBDRNOO66RCjDVh2rOBsQHgbNYG9UKaWCyfpGhvhA=;
	b=NK4Ub6a7Avf7wR1OuLA68dA12HL37rrprmEhrNMfzIpPEmUEtShBQKL6IMv+UJWRKdnD
	 3CLUVGnePXb2VGSC38378emIV2SM8pw8m31c6SUsD6XAKX6srjlOWUPklBuAdgRDeN3FU
	 E+Jqi22LYUrxRlqJTbc+5miGbUYaw3+QyPKOCC69bRo19udjipchNz3KdHoxPFOaf9Lbq
	 xyyvMtTyc0Qc042olpFVyLBBV7cCZyf1SPrC0e1rmJ1vTcL5zAeyGSPnjt5kPSqsAFO5o
	 QYpCtXsJ+KT0Dzson9Vw9EfCh9NYIFcaR4z70w3wKOTgFRL8dN5ZvqhDnC99j1oy/gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=FB5WMBKy;
	arc=none smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57457606A323
	for <linux-security-module@vger.kernel.org>; Thu, 10 Dec 2026 01:30:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57457606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=FB5WMBKy
Received: from pps.filterd (m0044010.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9LuvfT1528066
	for <linux-security-module@vger.kernel.org>; Wed, 9 Dec 2026 17:30:54 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=pukBDRNOO66RCjDVh2rOBsQHgbNYG9UKaWCyf
	pGhvhA=; b=FB5WMBKyiKeG5flQOKEc47LcEYWFaTfWposYs3zw0L30seD0S3u/K
	JyYCw4f7SmQeoO44nPHvHN0Jgol5nc77NmLC8KGJSAoGx9nUCNyQ4qyptS8cqnRh
	jIep2PINX4YxbH2iv2EXAIZhhx43gJdLQcNvc/euHW2+f9EZr1Gehb9itLuMBtev
	W6BxOhOS0zakQKQXuZMBax7U3CqmCrv88Z5CDMt12ze6G8reojwJDNg9PHNCTXcF
	gsANPMkBUlY+OyBnfOej+JfvXLeL8nF416J5z6WzcMemz7mPYb2bgGRWphMze760
	b6sbXM/sk/vwN46Y7zJVhwmWs3p2SE3WQ==
Received: from maileast.thefacebook.com ([163.114.135.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jex6t7ysg-4
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-security-module@vger.kernel.org>; Wed, 09 Dec 2026 17:30:54 -0800 (PST)
Received: from twshared43513.53.prn1.facebook.com (2620:10d:c0a8:1c::11) by
 mail.thefacebook.com (2620:10d:c0a9:6f::237c) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Thu, 10 Dec 2026 01:30:53 +0000
X-ThriftRelayHost: devvm45918.cco0.facebook.com
Received: by devvm45918.cco0.facebook.com (Postfix, from userid 235578)
	id EAEB131229900; Wed,  9 Dec 2026 17:30:52 -0800 (PST)
From: James Burton <jamesburton@meta.com>
To: <dhowells@redhat.com>, <jarkko@kernel.org>
CC: <keyrings@vger.kernel.org>, <linux-security-module@vger.kernel.org>
Subject: [PATCH 1/2] keys: Check keyring restrictions for request links
Date: Wed, 9 Dec 2026 17:30:45 -0800
Message-ID: <20261210013046.3454551-2-jamesburton@meta.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261210013046.3454551-1-jamesburton@meta.com>
References: <20261210013046.3454551-1-jamesburton@meta.com>
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain
X-Proofpoint-GUID: t99UwRAVYllMV_lAf1gATe-TtqOQwZ3W
X-Proofpoint-ORIG-GUID: t99UwRAVYllMV_lAf1gATe-TtqOQwZ3W
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAwNSBTYWx0ZWRfXyKMGv3FfsMdI
 HwUb7qOF3QYAXpwG7u4Y9GvSSKW9GMKiGCpyo3EURWV7ZWCDH1Wis00EZhpJQknRa7ZjQIQnPMU
 TLkHJyOgIEC1ReIUb7b7jpzQ54896gE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAwNSBTYWx0ZWRfX1RZeyMj10m2e
 uLMxkcJl6p7+2OKlKQX+0QfOHFRGKIFZxqU/tDlWONNPKg/FO0ORcpXm9XOECHgRdFaCjtDvXHV
 XdxvDgHRGn3dHpXfA19rcbuioCoq2XpZHMG94kgjaMhbE+Q0EO0pb0CFjWpZStbPYEl4y1/iIZl
 zNSoXCEY6YfdBFnlLwT/9nro8TD5g2eXFUxmTKxsKb8b+Pn8GihSXhLzouT4GWOWuOlUqwjUZpg
 cD3E/SD3haZ3JxunKYWsdcQ7nlxHtg/qtK40/F0Xoq35Vu7K6BrKcR4tq1xuzEOSrZ72mgGirmo
 WOAQYeKmCPr68E86ay7GxNgnFgtGn4BUOOmKiFdlxWCOwDhDwkUTYXlQEKS/pBYkDJcudnPcX8t
 7pysNs9J2mDr0LOOtZ8Whyy3XISiJ+8xIn9GMQbsS1Y1npaXifOf9m0g/BkfO4rkk4cvKpjXOU4
 r8XUuiLMXStHKHgFEWw==
X-Authority-Analysis: v=2.4 cv=NcFzRGD4 c=1 sm=1 tr=0 ts=6b1a00ce cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22
 a=8elwO82fXORLTBIkMd32:22 a=VabnemYjAAAA:8 a=nYhgXDc9Ru5a0wM7yVAA:9
 a=gKebqoRLp9LExxC7YDUY:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01

A request-key construction links its target into the destination keyring
before the upcall runs.  Unlike other link paths, construct_alloc_key()
does not apply the destination restriction.  A failed upcall can therefor=
e
leave a negative key in a ring with a deny-all restriction.

The construction link predates restricted keyrings.  Commit 5ac7eace2d00
("KEYS: Add a facility to restrict new links into a keyring") added check=
s
to the other link paths but did not cover construct_alloc_key().

Reproducing this with a protected key in a deny-all ring showed that a
write-only requester replaced the protected link with a negative result.
Check the restriction under the keyring semaphore before publishing eithe=
r
a fresh construction key or a duplicate found during the construction
lookup.  A refusal now returns the restriction error without starting the
upcall.

Fixes: 5ac7eace2d00 ("KEYS: Add a facility to restrict new links into a k=
eyring")
Signed-off-by: James Burton <jamesburton@meta.com>
---
 security/keys/internal.h    |  1 +
 security/keys/keyring.c     |  2 +-
 security/keys/request_key.c | 10 ++++++++--
 3 files changed, 10 insertions(+), 3 deletions(-)

diff --git a/security/keys/internal.h b/security/keys/internal.h
index 73d71de274c2..f24365daf424 100644
--- a/security/keys/internal.h
+++ b/security/keys/internal.h
@@ -101,6 +101,7 @@ extern int __key_move_lock(struct key *l_keyring, str=
uct key *u_keyring,
 extern int __key_link_begin(struct key *keyring,
 			    const struct keyring_index_key *index_key,
 			    struct assoc_array_edit **_edit);
+extern int __key_link_check_restriction(struct key *keyring, struct key =
*key);
 extern int __key_link_check_live_key(struct key *keyring, struct key *ke=
y);
 extern void __key_link(struct key *keyring, struct key *key,
 		       struct assoc_array_edit **_edit);
diff --git a/security/keys/keyring.c b/security/keys/keyring.c
index 357f56360810..589f16b9d934 100644
--- a/security/keys/keyring.c
+++ b/security/keys/keyring.c
@@ -1425,7 +1425,7 @@ void __key_link_end(struct key *keyring,
 /*
  * Check addition of keys to restricted keyrings.
  */
-static int __key_link_check_restriction(struct key *keyring, struct key =
*key)
+int __key_link_check_restriction(struct key *keyring, struct key *key)
 {
 	if (!keyring->restrict_link || !keyring->restrict_link->check)
 		return 0;
diff --git a/security/keys/request_key.c b/security/keys/request_key.c
index 22cd66a44da5..46e25cd402b3 100644
--- a/security/keys/request_key.c
+++ b/security/keys/request_key.c
@@ -428,7 +428,11 @@ static int construct_alloc_key(struct keyring_search=
_context *ctx,
 		ret =3D __key_link_begin(dest_keyring, &key->index_key, &edit);
 		if (ret < 0)
 			goto link_alloc_failed;
-		__key_link(dest_keyring, key, &edit);
+		ret =3D __key_link_check_restriction(dest_keyring, key);
+		if (ret =3D=3D 0)
+			__key_link(dest_keyring, key, &edit);
+		if (ret < 0)
+			goto link_alloc_failed;
 	}
=20
 	mutex_unlock(&key_construction_mutex);
@@ -449,7 +453,9 @@ static int construct_alloc_key(struct keyring_search_=
context *ctx,
 		ret =3D __key_link_begin(dest_keyring, &key->index_key, &edit);
 		if (ret < 0)
 			goto link_alloc_failed_unlocked;
-		ret =3D __key_link_check_live_key(dest_keyring, key);
+		ret =3D __key_link_check_restriction(dest_keyring, key);
+		if (ret =3D=3D 0)
+			ret =3D __key_link_check_live_key(dest_keyring, key);
 		if (ret =3D=3D 0)
 			__key_link(dest_keyring, key, &edit);
 		__key_link_end(dest_keyring, &key->index_key, edit);
--=20
2.53.1-Meta


