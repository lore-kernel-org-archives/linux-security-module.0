Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.153.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796866257;
	b=qpBigdC6zijbhDPMS56bEcOyAj4SxrS4DR+CXYu9KRufTEOlw1+fFbNlrvNDTl6N/ZLK
	 yrA99PsiP9moAAudf9+dikywuON+de0Sb9l1M4wRuagCoXusPIrna/R9v9C8WtY/o1HCq
	 9atjWlw4qICZk6KgkjBccFpVTydnlau4PKC/lQeoFJ1v2PNsqLg9bczIs9Zfw+zxXFeZq
	 bcb9i411uWWHeVLPk8Flk2jjwraaiURM9uLL+gwbbeSLZqjtt8j/8dm1fzhyVfYHbZ5HB
	 5/amNUTMxIXyBXYhp11vI/5GDWKw6hzUIenZprpz3LwBY/wwuGexRdIiUtxHD0b/BDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796866257;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-ThriftRelayHost:Received:From:To:CC:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version;
	bh=hB1u5WMVDPlsLToOChmx9Id1h4AJh9bH6u8kqfNLesY=;
	b=1fkQIrETTCmPZxkc/3nNCqtJUZVhZ4RR4TOpiT6Jh7JsBwP1Q4/VRKzi4DKJSbMr6b+O
	 VBzYeWCrTDcRTxj4VzBoxzYvd+lWFbU/JJ2JxaGFHuvD7b4vRfyq0HitzX6J4WEGxJ9u0
	 r5HR2nJSUaaqz/45q5JR6Dfr04UkHiPPxcX0oDcvwEHWFKpZBtQ1NWLOACn86ot8O16pg
	 o3g9VNEgk0Fhs5v8L6YVIffS18XJfzhzd8C8Df7ULnYdd+fPO9MaADK/QfIT2NXdBVaoS
	 Ccmm/jgTOQ+VHENDBiGjVaFxJTA47Nh6DOFTrlJQ5R7xW/tEbjdGXEJlb0NzDnx10zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=YsMpQ4IW;
	arc=none smtp.remote-ip=67.231.153.30
Received: from mx0b-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AD9E606A31A
	for <linux-security-module@vger.kernel.org>; Thu, 10 Dec 2026 01:30:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AD9E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=YsMpQ4IW
Received: from pps.filterd (m0109331.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9J1OoJ2579228
	for <linux-security-module@vger.kernel.org>; Wed, 9 Dec 2026 17:30:56 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=hB1u5WMVDPlsLToOChmx9Id1h4AJh9bH6u8kq
	fNLesY=; b=YsMpQ4IWJkD6Zl6RWS6vtHFvrJVIX1OkgxWc1k5+Do8rnhlbcNpxp
	iuqQGzPXtIUe2QkjvWfS9rDejLwcow1RO2VtunvnLG75IpYuweXrRjCp23buwDhT
	yTuFTEjhWMNbSllAjFVFYEutlFMcVlK/wp4rXylc7E4oouQVhN+vof+Jhl3FWeW+
	nY4LxldBaWhCSg3H4yleL3KN+k7tmYYlgJSDV6QpQduM54/H4X0PyXFwW1qXr6x+
	jDcKTXlDRn3SH0PEGTyhUoopnw9J3zzMxOQSey6vny6AsDvLBp27axXPrSRWR7nU
	f7SYwlsJKNNGh0odKfOm7lzI5pH3X5Ysw==
Received: from maileast.thefacebook.com ([163.114.135.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jemf65apx-7
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-security-module@vger.kernel.org>; Wed, 09 Dec 2026 17:30:56 -0800 (PST)
Received: from twshared43513.53.prn1.facebook.com (2620:10d:c0a8:1b::30) by
 mail.thefacebook.com (2620:10d:c0a9:6f::8fd4) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Thu, 10 Dec 2026 01:30:55 +0000
X-ThriftRelayHost: devvm45918.cco0.facebook.com
Received: by devvm45918.cco0.facebook.com (Postfix, from userid 235578)
	id 72B343122994D; Wed,  9 Dec 2026 17:30:54 -0800 (PST)
From: James Burton <jamesburton@meta.com>
To: <dhowells@redhat.com>, <jarkko@kernel.org>
CC: <keyrings@vger.kernel.org>, <linux-security-module@vger.kernel.org>
Subject: [PATCH 2/2] keys: Preserve user key expiry across updates
Date: Wed, 9 Dec 2026 17:30:46 -0800
Message-ID: <20261210013046.3454551-3-jamesburton@meta.com>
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
X-Proofpoint-ORIG-GUID: jYQm5dh5E3IzBey0bhW3YCWo4LSsXEyj
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAwNSBTYWx0ZWRfX7M4zf7BrxjXe
 hllMMEEh+/FGXNZ2e81z7sIM2wuo6nyImtEt9Kqx0lC680T+665a3OCh7+CoVqUIZeDchZGGBWp
 5VReP87m6n5Z/zUIEZ/q/k/kxLsGKR7zLy+wLXd3KDXSy3UKejdhaCfUz1NM/8yHqQzBHyYMNlj
 +oZpO03vNeAjUOG1terMp4n9e5hnmhDtUiIYJDV3qrqEsCaGUwLGX+J9Fo37W/sSIAHGA427svH
 /RtVyMWXgN72h8km43SzH/2HXnTA94ybV3bc5qpOayPGgeFKprgsNZT0ss8FsjTp8AoJALHS+A9
 gXyQzuAp+RoKI/8rbQYmLyj16y3Arge5pS/gm0B34DZd+E8iJoBR+iW/W+c2QhrnwhuA5KYxtT8
 sNvdu6XlXyB/OqIvrGtVjscq+w5pvZFz1pBsTp4grRsF31wIp3ilPaevrlFgxxCqZOLo3sM2+hQ
 frfkb4ZcIx2pBGQMz+A==
X-Proofpoint-GUID: jYQm5dh5E3IzBey0bhW3YCWo4LSsXEyj
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAwNSBTYWx0ZWRfX2178dJzfhjez
 CRoBu7VAIrpuSkQBqTZqGccnkUHSYMdo1FCcsQfgrmkqCss6Kh+ZHNPGpswSHp/bLsmFqDO68Zw
 b5++k5Jl2/Hv9UcJt+TpI5g+9dE37co=
X-Authority-Analysis: v=2.4 cv=ausnmiZV c=1 sm=1 tr=0 ts=6b1a00d0 cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22
 a=wpfVPzegXHpEFt3DAXn9:22 a=VabnemYjAAAA:8 a=PbL_TS4EBngy6JHT-a0A:9
 a=gKebqoRLp9LExxC7YDUY:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01

KEYCTL_UPDATE initializes the preparsed expiry to TIME64_MAX.
user_update() applies that value along with the replacement payload, so a=
n
update of a finite user or logon key also makes the key permanent.  Conte=
nt
Write and Setattr are separate permissions.

Reproducing this with a finite user key showed that a write-only delegate
was denied KEYCTL_SET_TIMEOUT but made the expiry permanent with
KEYCTL_UPDATE.  Preserve a positive key's current expiry unless its
preparse method supplied a finite replacement.  Keep the existing behavio=
r
for updates that positively instantiate negative keys.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: James Burton <jamesburton@meta.com>
---
 security/keys/user_defined.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/security/keys/user_defined.c b/security/keys/user_defined.c
index 6f88b507f927..eb7cfdc99aac 100644
--- a/security/keys/user_defined.c
+++ b/security/keys/user_defined.c
@@ -108,8 +108,12 @@ int user_update(struct key *key, struct key_preparse=
d_payload *prep)
 	if (ret < 0)
 		return ret;
=20
-	/* attach the new data, displacing the old */
-	key->expiry =3D prep->expiry;
+	/*
+	 * Attach the new data, displacing the old.  Preserve a positive key's
+	 * expiry unless preparse supplied one.
+	 */
+	if (!key_is_positive(key) || prep->expiry !=3D TIME64_MAX)
+		key->expiry =3D prep->expiry;
 	if (key_is_positive(key))
 		zap =3D dereference_key_locked(key);
 	rcu_assign_keypointer(key, prep->payload.data[0]);
--=20
2.53.1-Meta


