Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.145.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918374;
	b=h2X6Q0d4ar7J5a4qKcA5TDrsMz5E55WHyfkH1Fco3dKPNP1S44uyN5fTrPdK8VunuOTs
	 hIOgyQM39/jrWwOmqiN0HtvQh90kU36SyFKJ1lgB5YgUTrZo+9YhG3NvcLnwbJ2kDm1Dp
	 0LDeFmCa/mUVRfrwWwEOYupVFRvpSvHA81DeEAVkD/5jzdswnEX7yJb/V9rc20AZSy2rt
	 ZmF2wUmG95CxpYP6PZ1yxjHc/UBKNm/1w7LS5EM1pPFx7mFr7lKqDZY4Zzyar4zG24dnp
	 bvPWl2UTd5lg4GK08umFdPwqGLuCuncgcyBv9i69PwPSJK4uzT+k6v6gJVpMyeMIh0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918374;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-ThriftRelayHost:Received:From:To:CC:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:Content-Type:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version;
	bh=bW/Sq1KANpaeOZhgxCVFEKGDhfhXsxRmNnynY14Smdc=;
	b=v4SYksIMzyl+U4kCaG7UEwyTfke+18Sl6JyoT5WfkbkgUpdS69alaYMAkj5vqoPt80Nq
	 BYRttrhwrSM7kS3lqw8rn00Bmz90i0Ox/C/i27GVI/TUD7uijuFnDynwhZG6CVtoXO7ok
	 6grdwJyNs0CeRhTUj7kgax1QPyda9yBXMhXxLobDvCbal1mINeJru9ocmGTZqwy+0yZrT
	 chhJt3By+xl2CSUIYAQ6eAn0AK+z5v8pqGDlxzEzYm8L9lXKvXHuvz0nY0QC1gVyHTi+l
	 QtenUsqA9PS6mUjSwmqgeGjHtRXHWjAyAxdvR8I9tSpujT1+z8JfLDqomR8pqVTByrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b="UgCVtu/A";
	arc=none smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA986606A68F
	for <linux-security-module@vger.kernel.org>; Thu, 10 Dec 2026 15:59:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA986606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=UgCVtu/A
Received: from pps.filterd (m0109334.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA48JSl1025209
	for <linux-security-module@vger.kernel.org>; Thu, 10 Dec 2026 07:59:33 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=pps82601-s2048-2026-q3; bh=bW/Sq1KAN
	paeOZhgxCVFEKGDhfhXsxRmNnynY14Smdc=; b=UgCVtu/AIvCt6Ldz8+pEeKaHx
	FVfGGRoLT4xh8JR91SsHpwvqBWldKWbbUAbHAS+XE7NTXLdrNev8Ks66ITqW6Isy
	pmE2oz80OnWCnH6rRx8/bgNLE3R2ib/T5eGRehzmmTP3zU0d10Xy1I2sq23FFvfx
	O9494ZRO4Z2HQr0Sap3/8Cd8Kol1Azo8cPTr6bahFC8srMIkQYX/4Ae+wMMaWWva
	lGW+z7KuButYDNWCPkSWK+a9Jg0OofI3ZnhEK5kRCNFJ7CBDgF1BZPEZEbXsRttE
	4951K6PkBc2U83tPFKpv4JkU949FllXbVuGogLuiyLbUL6eGDQYqZFGi91vqg==
Received: from mail.thefacebook.com ([163.114.134.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jfmdskec4-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-security-module@vger.kernel.org>; Thu, 10 Dec 2026 07:59:33 -0800 (PST)
Received: from twshared3824.54.prn1.facebook.com (2620:10d:c085:208::7cb7) by
 mail.thefacebook.com (2620:10d:c08b:78::c78f) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Thu, 10 Dec 2026 15:59:32 +0000
X-ThriftRelayHost: devvm45918.cco0.facebook.com
Received: by devvm45918.cco0.facebook.com (Postfix, from userid 235578)
	id 2CC7C314EE16B; Thu, 10 Dec 2026 07:59:29 -0800 (PST)
From: James Burton <jamesburton@meta.com>
To: <dhowells@redhat.com>, <jarkko@kernel.org>
CC: <keyrings@vger.kernel.org>, <linux-security-module@vger.kernel.org>
Subject: [PATCH v2 0/2] keys: Fix restricted request links and finite expiry
Date: Thu, 10 Dec 2026 07:58:50 -0800
Message-ID: <20261210155852.2962043-1-jamesburton@meta.com>
X-Mailer: git-send-email 2.53.1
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MyBTYWx0ZWRfX6Kpmltc+shev
 cdj87WMKFoQTg4BfXMQdiEIvNobX1NRppGRQm7ILvJS3XoSmVx/YY7f//SCPC/xoFLKF5gN68U4
 FYUkwZAcp9FwOc0VpAmMqwy5TfB0XBw=
X-Proofpoint-GUID: kxeGz1svn0cVAAM9WwXMMjEd6hbA7fW8
X-Authority-Analysis: v=2.4 cv=RNkmjIi+ c=1 sm=1 tr=0 ts=6b1acc65 cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22
 a=crHB47gyY4rKiduisYu9:22 a=VabnemYjAAAA:8 a=sv3Qi_DxXXX9e351XhoA:9
 a=gKebqoRLp9LExxC7YDUY:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MyBTYWx0ZWRfX6pJQJ9G7gPXL
 hkWHqaDyIFrWI3afzhjedYe50CVqSt21Gl85EnyuKt0J0dSLiwHfIqw/qjf5WglCYErFRSE3hes
 PV0hHAN51mvuVrIBLC2cKWkuB3p0tuC/YB36RU5XzIDV6HBdguiKOL2333TKyUDUlkOvA2yT7Dt
 J6xYwxRPbfI8XZHLyJtqfkKZglas5cUOQlAJuokh7jPEqjpEV/QvM+ChbV2JNy44hnX0MklfEmz
 Npw1b0/1Vu+l3nIjCYAlXgBy5W+5A0JGkmzrZB9Y4hQtPym0VB7BcovI4C701oKaGVaYo5x+IWG
 HyYw+9LRL/XKgRZ/r+DB7RpEJaMxhbBzWN1YfWvhzsqYV3wXl8H7MRXDTIyEgapZvErFz70ylKJ
 K/yeN43aUqp6VhjKddZ0ToAKBhbNLU/LoQFzFgnuOa9kjkGlG63YferC2LIK9tP3VVXMA/ICPlf
 DAT0+wqyopvh3pKU48Q==
X-Proofpoint-ORIG-GUID: kxeGz1svn0cVAAM9WwXMMjEd6hbA7fW8
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01

This series fixes two key update paths whose effects do not match the
permissions or restrictions applied to ordinary key operations.

REQUEST CONSTRUCTION IGNORES KEYRING RESTRICTIONS

Affected version: b83b037f934ea2bca81cc159e11e6814bb435ac7, present since
5ac7eace2d00.
Description: A request-key construction publishes an uninstantiated key i=
n
its destination without applying that keyring's restriction. A write-only
delegate can therefore replace matching protected content in a deny-all r=
ing
with a negative key when the upcall fails. The restriction blocks an ordi=
nary
addition of the same key.
Reproducer: available, sent separately to maintainers.
Conditions: The delegate needs Write on the keyring and its serial. The o=
wner
has restricted that ring. No capability is needed and only CONFIG_KEYS is
required.
Suspected location: security/keys/request_key.c:construct_alloc_key().
Proposed fix: do not pre-link a fresh construction into a restricted ring=
.
After construction, wait for an existing target and link it outside the
construction locks with key_link(), which checks the real payload.
Mitigation: Do not delegate Write on restricted keyrings until the fix is
applied; ring owners can unlink an unexpected negative construction resul=
t.

USER AND LOGON UPDATES CLEAR LIVE FINITE EXPIRY

Affected version: b83b037f934ea2bca81cc159e11e6814bb435ac7, present since
1da177e4c3f4.
Description: KEYCTL_UPDATE and the update path in add_key() start with an
infinite preparsed expiry, and user_update() copies it to user and logon =
keys.
A write-only delegate can make an unexpired finite key permanent while di=
rect
KEYCTL_SET_TIMEOUT remains denied because the delegate lacks Setattr.
Reproducer: available, sent separately to maintainers.
Conditions: The delegate needs Write on a known unexpired finite user or =
logon
key. No capability is needed and only CONFIG_KEYS is required.
Suspected location: security/keys/user_defined.c:user_update().
Proposed fix: retain only a positive finite expiry that is still in the f=
uture;
expired keys continue to return to the normal no-expiry state on update.
Mitigation: Do not delegate Write on lifetime-limited user or logon keys =
to
code that must not extend their lifetime; rotate or revoke affected keys.

Changes since v1:
- Defer restricted fresh request links so signature restrictions inspect =
the
  instantiated DER payload instead of returning ENOPKG before the upcall.
- Wait for an already-present construction and link it after both constru=
ction
  locks are dropped, with key state acquire ordering supplied by the wait=
.
- Remove restriction callbacks from user->cons_lock, avoiding the module-=
load
  deadlock identified in review.
- Disclose that add_key() shares the update path and that live finite-key
  behavior has changed since Linux 2.6.12; document the new rule.
- Preserve expiry only while it is finite and unexpired, so add_key() can
  restore an expired key as documented.

Previous series: <20261210013046.3454551-1-jamesburton@meta.com>

James Burton (2):
  keys: Check keyring restrictions for request links
  keys: Preserve active user key expiry across updates

 Documentation/security/keys/core.rst |  4 ++++
 security/keys/request_key.c          | 29 +++++++++++++++++++++++++---
 security/keys/user_defined.c         |  6 +++++-
 3 files changed, 35 insertions(+), 4 deletions(-)


base-commit: b83b037f934ea2bca81cc159e11e6814bb435ac7
--=20
2.53.1-Meta


