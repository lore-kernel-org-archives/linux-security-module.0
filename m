Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.153.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918380;
	b=dM9JES+R6JVlcT8/nxKcA9sUGg7I6aRgt+2g217RSVGIJbHmxUgAUx8ahiwaSLiUY0nx
	 TMaWMcVQf+BbRzxZt8e6Nv54ghtg0jmSX5A10PCpDUUmlUnlTYBEaKONfEAVihaTwAY2c
	 wdmaUQUQV580QP9ozsGL/jqK25Ds+yF/gR9oAbl1wpJRA6aSgmBsFUN8+i0LH6d51NS7c
	 rsB7HG5xf+dGmdKOqYr5Nv0JamfBmzSAOa1bElcWhBabvU2GD/QOQEeVCeDjmDEAmWXcP
	 CEh+s8/F7BxflWkAmUnvCdPlOuhNhDA4C4Lq6qpBBYQk6ydO+TT+uvAKo97CkY9fbsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918380;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-ThriftRelayHost:Received:From:To:CC:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version;
	bh=HM4AQEKzH5K+8OKc65ykIo2aeNR0MLiL4aQNcnqZZv0=;
	b=Z3fmXzYBqpUGLmjTeJDSSatKL/DG0dQjy5pJ0RT5VW7gchA9/ots9HWquLatWUKUO/d6
	 +bLRpteFwjkbjF7Tvd/HtZJGTKUCLzzhEaFCBc7/Ba8THGBr0b+hHCOqxv5AWHJa5vWYb
	 KCWYtGVJKk8IiOESjkKpl8NKyr/pFE7PAaWXR4yLH12cOmXXaWPvRPu+pZjSadwbXafcv
	 9NPzkBTjdCOarHrrdbjCqoDbq3jhfHqpgc/j19w4pzuhYLJh6DnD1lKknlejCEPGwCBkU
	 WL2HWWvW9GJ9SbiXNXPwBcHAoYwwjvyS9cCrw4QQ4yjvxXQsSxUGQhlgO4VtxNFl2eQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=F4gyZq1h;
	arc=none smtp.remote-ip=67.231.153.30
Received: from mx0b-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18246606A327
	for <linux-security-module@vger.kernel.org>; Thu, 10 Dec 2026 15:59:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18246606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=F4gyZq1h
Received: from pps.filterd (m0528006.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA9hvFt3484295
	for <linux-security-module@vger.kernel.org>; Thu, 10 Dec 2026 07:59:39 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=HM4AQEKzH5K+8OKc65ykIo2aeNR0MLiL4aQNc
	nqZZv0=; b=F4gyZq1hmJS2Xqzk/kubn+s4//qXLZBNWnZgo6fj9EKuiiRgRF/eY
	6yJ4YbcKKMpdoDc4hRKR6isi92E9WmzFuNg3Ge+AgqRjJlqnRRwHtrxgd8H+wiOA
	cIe3LWoCJl1NTT98rwE6g9V8rWH8rAjXC8/EltxH010N3WnOhldIgWXPb546CezJ
	DUHirBYDw32jVRhP09MVoEWWiW835sTEU2GktuTq+yZGM1ZUah5bgj6ts7XBrjdM
	ZjiLP1JR5GmXT5y35e+CCprIUZy13lpkK6hvvBtgiWx3Fq4A5Q89lGcH1kDj1V0P
	7vgFK2mRnJhxPwQZfWmhMP2mGt+tngkMg==
Received: from maileast.thefacebook.com ([163.114.135.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jfsq51yuh-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-security-module@vger.kernel.org>; Thu, 10 Dec 2026 07:59:38 -0800 (PST)
Received: from twshared53479.51.prn1.facebook.com (2620:10d:c0a8:1b::30) by
 mail.thefacebook.com (2620:10d:c0a9:6f::237c) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Thu, 10 Dec 2026 15:59:38 +0000
X-ThriftRelayHost: devvm45918.cco0.facebook.com
Received: by devvm45918.cco0.facebook.com (Postfix, from userid 235578)
	id 13DAB314EE28E; Thu, 10 Dec 2026 07:59:36 -0800 (PST)
From: James Burton <jamesburton@meta.com>
To: <dhowells@redhat.com>, <jarkko@kernel.org>
CC: <keyrings@vger.kernel.org>, <linux-security-module@vger.kernel.org>
Subject: [PATCH v2 2/2] keys: Preserve active user key expiry across updates
Date: Thu, 10 Dec 2026 07:58:52 -0800
Message-ID: <20261210155852.2962043-3-jamesburton@meta.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MyBTYWx0ZWRfXwBcmhZRkfAd1
 a7cgeT7vYCBoHeWNsHfvrnhfZUQWBleSS2g0thZWZp/iywV8iVSk30LbkpTzcLs4niZm8QxKe97
 mSJhfgX4FXQAY5kZQNJ2I2cAMfjcMqw=
X-Proofpoint-GUID: gCYU5zGWc0DfZ61bXJ6HwIbj3cOv1-ck
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MyBTYWx0ZWRfX52L7ecc1LlRL
 1vs0zJfj9M1epBU4eXtzgNNyXB763Dhh4s+UYBdMGCJgc4N654nebRRFf3KT+y3C3uasFcGBLEU
 Dhl1vJN1yqHlzeg2r0W4sAVmYAFKFOWKKEfXTz4bbXa3hvAV9UauluSGoayP+C0pK0a6gv07nC/
 fjg9JNiTCcwG40wvrwZJgSMLxHJy23RrjtmSM1hvOY+KivhprxtnCcz1VWa7QMohOmRn+mApbSa
 LuQkVF3Z5snhidX1DaHG7CLc/56HHlSZfBcQFDqSPhLZs1h7DDOQJQAZJHUpl/OsTWVStdWVMPW
 n7FEWCbFE6Q8I9vlFlu9cztDMnoo28iO4y+GNUQEAKl8wE8N/ANcZ8w/EHVdnY76UaSch/KMMM1
 8ARye3yQlt8cOuau+Ti8n7ghyKI3kmUl/fG3r1C+10VzayTSrdAZN7/Jb2XY8QWuD/YM8uqskF9
 1SP/PuwmVl2pANx7b9A==
X-Authority-Analysis: v=2.4 cv=SZdi5fRu c=1 sm=1 tr=0 ts=6b1acc6b cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22
 a=kkcUborcUVj0H7zxAXTl:22 a=VabnemYjAAAA:8 a=XaFBwdKCzhbRjWYpU04A:9
 a=gKebqoRLp9LExxC7YDUY:22
X-Proofpoint-ORIG-GUID: gCYU5zGWc0DfZ61bXJ6HwIbj3cOv1-ck
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01

KEYCTL_UPDATE initializes a preparsed expiry to TIME64_MAX.
user_update() applies it with the payload, so updating a finite user or
logon key also makes it permanent. Content Write and Setattr are separate
permissions. add_key() reaches the same update method when it finds a
matching key in the destination.

This changes behavior present since Linux 2.6.12 for live finite keys.
Retain their deadline so a holder of Write permission cannot extend the
lifetime chosen by a holder of Setattr permission.

Preserve only a positive finite expiry that is still in the future.
Applying the normal preparsed no-expiry value to an expired or
non-positive key keeps the documented behavior in which an expired or
negative key can be updated back to a normal state.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: James Burton <jamesburton@meta.com>
---
v2:
- Preserve only an unexpired finite expiry; let expired keys return to th=
e
  normal no-expiry state.
- Disclose the add_key() path and long-standing behavior change, and docu=
ment
  the rule in core.rst.

 Documentation/security/keys/core.rst | 4 ++++
 security/keys/user_defined.c         | 6 +++++-
 2 files changed, 9 insertions(+), 1 deletion(-)

diff --git a/Documentation/security/keys/core.rst b/Documentation/securit=
y/keys/core.rst
index a60b2f725a0b..0d27830e8176 100644
--- a/Documentation/security/keys/core.rst
+++ b/Documentation/security/keys/core.rst
@@ -502,6 +502,10 @@ The keyctl syscall functions are:
      The payload is of length plen, and may be absent or empty as for
      add_key().
=20
+     Updating an unexpired user or logon key through this operation or
+     add_key() retains its finite expiry, while updating after expiry re=
stores
+     the key without an expiry.
+
=20
   *  Revoke a key::
=20
diff --git a/security/keys/user_defined.c b/security/keys/user_defined.c
index 6f88b507f927..5c26c49b29d3 100644
--- a/security/keys/user_defined.c
+++ b/security/keys/user_defined.c
@@ -109,7 +109,11 @@ int user_update(struct key *key, struct key_preparse=
d_payload *prep)
 		return ret;
=20
 	/* attach the new data, displacing the old */
-	key->expiry =3D prep->expiry;
+	if (!key_is_positive(key) ||
+	    prep->expiry !=3D TIME64_MAX ||
+	    key->expiry =3D=3D TIME64_MAX ||
+	    key->expiry <=3D ktime_get_real_seconds())
+		key->expiry =3D prep->expiry;
 	if (key_is_positive(key))
 		zap =3D dereference_key_locked(key);
 	rcu_assign_keypointer(key, prep->payload.data[0]);
--=20
2.53.1-Meta


