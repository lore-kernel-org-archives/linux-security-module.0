Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.145.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918375;
	b=W6IyWuq9DW/S3WmblJYD9Ri+tbrKTwY3OPqPaS4nLlxS3mK6FoZT/NSzESbxgZCU3Jzo
	 I2GXuo+IZoz7/I7JF4jHHSYwtRTD5htFSFXG3ziw/KeSjVEeTvIsdsEdfg2ZGIkgfAR0c
	 mfTlbO9IiZ320BSkss/BxAWOWwFxfbY0x5GNMaBAPZbUD1MH5LQWq7SSSmkoTCv3PX1p3
	 HY+o4GhiJMbDPQEnl/GvbYJChHfjpQSzgygdlISXbrLHbr6MeqIbcQ1hIx3uWrZCvxuSE
	 FITM+Lx+dC46VYv9iNfUBedbEnI+64jPj+l08O22gt8H3sQWh8KFHf0sxJKnmbLV/8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918375;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-ThriftRelayHost:Received:From:To:CC:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version;
	bh=7+9YGJCpEw6ioKLyTLgzNdWDk5CM9KqkviIEaU3PM9M=;
	b=CkZ2I3zlMJvZIqGrvnWigXdzBjZo3OcpgXcMMtGbaDkbuvfHAg0G48wrhzdEgA2iYOeQ
	 QqrE4TVipO7/rRhmJ2nDmYpseJ+yF680bOeTS5DLeDbXX3qTWRlalaYxksJdk+MatKBh3
	 bchWM7KDI25S7u+iJPZ4fUlTuPNWEKRI1LwZmwGbtsA+uBF6RUiYg1MRUxDtGwJjaheaw
	 26klWkmlFFADrFBw2fkYKX9SfUkuYbeFxKUsbASVG9hcvaPNKLeZs3CMNiacQfvLrS5gg
	 1ttxMXWomsxknHzHpNZMI2/lsVTKSx2Em5gRr+3M9d4QN58cX5w7Oit3fC3Tq+bY+iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=Ak4nY22I;
	arc=none smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC688606A68F
	for <linux-security-module@vger.kernel.org>; Thu, 10 Dec 2026 15:59:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC688606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=Ak4nY22I
Received: from pps.filterd (m0109334.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA48JSn1025209
	for <linux-security-module@vger.kernel.org>; Thu, 10 Dec 2026 07:59:34 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=7+9YGJCpEw6ioKLyTLgzNdWDk5CM9KqkviIEa
	U3PM9M=; b=Ak4nY22IVu6wFXdnXSXE91kOBZDG99ofB0gxqh5hXTvkADklgaL7q
	UXPVsXKOQWjZ9p1A8I6zfeLL96uHQoTQCD8Z1ubQgF7hl13bZWo+V7pW9hefY/9Y
	AHIc/eceZk0mO0I/Q3onN+JmllKlx1zKMRgcm7TYbmjbCN+jF+Rr2gdp7blUhEwM
	bZ7oyMyF9aEse4YCly8WQXcTmk4rUT1N6N/PmLNHBFfj+4Sl+Ui+P7iJxrGuwLtV
	8iP6xgc8xSzpEx2v3AuMCdzLwxOextcl897M6Ne8p9dwkdpqlsLsD4HfI+3P04k6
	SxUsv57Le84GQkR9qP6h58P6/dUAt1+hg==
Received: from mail.thefacebook.com ([163.114.134.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jfmdskec4-3
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-security-module@vger.kernel.org>; Thu, 10 Dec 2026 07:59:33 -0800 (PST)
Received: from twshared109544.02.prn6.facebook.com (2620:10d:c085:108::150d)
 by mail.thefacebook.com (2620:10d:c08b:78::c78f) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Thu, 10 Dec 2026 15:59:33 +0000
X-ThriftRelayHost: devvm45918.cco0.facebook.com
Received: by devvm45918.cco0.facebook.com (Postfix, from userid 235578)
	id DECA5314EE1B1; Thu, 10 Dec 2026 07:59:30 -0800 (PST)
From: James Burton <jamesburton@meta.com>
To: <dhowells@redhat.com>, <jarkko@kernel.org>
CC: <keyrings@vger.kernel.org>, <linux-security-module@vger.kernel.org>
Subject: [PATCH v2 1/2] keys: Check keyring restrictions for request links
Date: Thu, 10 Dec 2026 07:58:51 -0800
Message-ID: <20261210155852.2962043-2-jamesburton@meta.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261210155852.2962043-1-jamesburton@meta.com>
References: <20261210155852.2962043-1-jamesburton@meta.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MyBTYWx0ZWRfXyLP7XpGjvfAM
 QgkBW8G9lz4D6Vc86DKFpRCs98pTHdWqk76HyKe8+fe9XfJ2RLfrZXz6aFdJJgJHihjiO6nyauN
 SJvnmMCsFNrnPEfrCnrR0OlMc5F9Y88=
X-Proofpoint-GUID: Mw-e37xSqjyRDcALoMOFlY2erwMU8E67
X-Authority-Analysis: v=2.4 cv=RNkmjIi+ c=1 sm=1 tr=0 ts=6b1acc65 cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22
 a=crHB47gyY4rKiduisYu9:22 a=VabnemYjAAAA:8 a=-7d0ozPQIOLfakC5pWkA:9
 a=gKebqoRLp9LExxC7YDUY:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MyBTYWx0ZWRfXyjiJd5bJT72T
 slEi7ffFxp8qqVf+odV/gIGDsNtBvUv6tcY0LeLE4dpwQ3N2WxQ6j03R4dUL4cT3CXXEPoxkiUS
 LfPq1AHftnC2nxaKwrDJ+42wlKvAReVaRsqXmdJMh1FASnVSsRcAA8gc0klGRuUt2UaN1Qc2goD
 /VO+FPIAFBaVmdMLMNYbfA+ruIVmJnpNGvhpLSHvmA/Z484m9OT25eQUqTVQepdu70XlSY5X37p
 gdBPBx3dK2CGeero/dN1SiovkB+L2SGD/eYXmtUSOcCOW7mqXLhhHKWOsT/1fm/D3//z+8E13qZ
 hR7KFCaudUNhAurW8WZE4xBQbz6VrtEDNIZyTXrI7VIGwO5RYAzWAdNkBQ5OMagaYBhpbuV8Ure
 Bjv6tCVchry9dKQMOE1M/233p3CQI5+VCvE86gTGPk6rZKlDFOuUu717uj5siiC/PSrv0ugP0ui
 5g+AGpb8PYVr6ddIVTg==
X-Proofpoint-ORIG-GUID: Mw-e37xSqjyRDcALoMOFlY2erwMU8E67
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01

A request-key construction links its target into the destination keyring
before the upcall runs. Unlike other link paths, construct_alloc_key() do=
es
not apply the destination restriction. A failed upcall can therefore
replace matching protected content with a negative key in a restricted
keyring.

The construction link predates restricted keyrings. Commit 5ac7eace2d00
("KEYS: Add a facility to restrict new links into a keyring") added check=
s
to the other link paths but did not cover this case.

Do not pre-link a new construction target when the destination is
restricted. The instantiation and rejection paths then check the real
payload before linking. If another request already created the target,
drop the construction locks and wait for it before calling key_link(),
which checks the restriction under only the keyring semaphore. Apply the
same ordering when the initial search finds a key still under constructio=
n.

Fixes: 5ac7eace2d00 ("KEYS: Add a facility to restrict new links into a k=
eyring")
Signed-off-by: James Burton <jamesburton@meta.com>
---
v2:
- Defer restricted fresh links to instantiation, so restriction callbacks
  receive a real payload and a failed upcall leaves no negative link.
- Drop both construction locks, wait for an existing construction, and us=
e
  key_link(); apply that ordering to the initial in-progress search too.
- Keep unrestricted pre-linking unchanged and drop the internal helper
  export.

 security/keys/request_key.c | 29 ++++++++++++++++++++++++++---
 1 file changed, 26 insertions(+), 3 deletions(-)

diff --git a/security/keys/request_key.c b/security/keys/request_key.c
index 22cd66a44da5..3e3c4e79ca1d 100644
--- a/security/keys/request_key.c
+++ b/security/keys/request_key.c
@@ -376,6 +376,7 @@ static int construct_alloc_key(struct keyring_search_=
context *ctx,
 	struct key *key;
 	key_perm_t perm;
 	key_ref_t key_ref;
+	bool link_on_instantiation =3D false;
 	int ret;
=20
 	kenter("%s,%s,,,",
@@ -404,6 +405,10 @@ static int construct_alloc_key(struct keyring_search=
_context *ctx,
 		ret =3D __key_link_lock(dest_keyring, &key->index_key);
 		if (ret < 0)
 			goto link_lock_failed;
+		if (dest_keyring->restrict_link) {
+			link_on_instantiation =3D true;
+			__key_link_end(dest_keyring, &key->index_key, NULL);
+		}
 	}
=20
 	/*
@@ -424,7 +429,7 @@ static int construct_alloc_key(struct keyring_search_=
context *ctx,
 	if (!IS_ERR(key_ref))
 		goto key_already_present;
=20
-	if (dest_keyring) {
+	if (dest_keyring && !link_on_instantiation) {
 		ret =3D __key_link_begin(dest_keyring, &key->index_key, &edit);
 		if (ret < 0)
 			goto link_alloc_failed;
@@ -432,7 +437,7 @@ static int construct_alloc_key(struct keyring_search_=
context *ctx,
 	}
=20
 	mutex_unlock(&key_construction_mutex);
-	if (dest_keyring)
+	if (dest_keyring && !link_on_instantiation)
 		__key_link_end(dest_keyring, &key->index_key, edit);
 	mutex_unlock(&user->cons_lock);
 	*_key =3D key;
@@ -445,7 +450,7 @@ static int construct_alloc_key(struct keyring_search_=
context *ctx,
 	key_put(key);
 	mutex_unlock(&key_construction_mutex);
 	key =3D key_ref_to_ptr(key_ref);
-	if (dest_keyring) {
+	if (dest_keyring && !link_on_instantiation) {
 		ret =3D __key_link_begin(dest_keyring, &key->index_key, &edit);
 		if (ret < 0)
 			goto link_alloc_failed_unlocked;
@@ -457,6 +462,16 @@ static int construct_alloc_key(struct keyring_search=
_context *ctx,
 			goto link_check_failed;
 	}
 	mutex_unlock(&user->cons_lock);
+	if (link_on_instantiation) {
+		ret =3D wait_for_key_construction(key, false);
+		if (ret =3D=3D 0)
+			ret =3D key_link(dest_keyring, key);
+		if (ret < 0) {
+			key_put(key);
+			kleave(" =3D %d [linkcheck]", ret);
+			return ret;
+		}
+	}
 	*_key =3D key;
 	kleave(" =3D -EINPROGRESS [%d]", key_serial(key));
 	return -EINPROGRESS;
@@ -636,6 +651,14 @@ struct key *request_key_and_link(struct key_type *ty=
pe,
=20
 		key =3D key_ref_to_ptr(key_ref);
 		if (dest_keyring) {
+			if (READ_ONCE(dest_keyring->restrict_link)) {
+				ret =3D wait_for_key_construction(key, false);
+				if (ret < 0) {
+					key_put(key);
+					key =3D ERR_PTR(ret);
+					goto error_free;
+				}
+			}
 			ret =3D key_link(dest_keyring, key);
 			if (ret < 0) {
 				key_put(key);
--=20
2.53.1-Meta


