Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.145.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921043;
	b=aitfIH9TyiTx3zNRNpv0m4vzzYbG4vjypxm6FJUxOn6p9GhxUBH8bjUQTFBeqAIcReuu
	 ySWWxzLBMQMLEPmTvGRWbgAmkNFYIAFUz4dLciI7y/T1pu6J91piXM7O50NzMW/QpQwT9
	 7afGhWlL9Qku9oSJAxyYouU+KZ3pmLcYgU6MhzGBngF+eI1W9Axtu+RiERXrYMgoYfe7W
	 Nljx6e4Wi5iXxt8pvqmbTJr3ZWmQygxXcjkWCBD89umWsp5OU8cx/i/FUArXoyoczsmtC
	 0qB4X+rQjhko7Sh4fkYIHuWSfUMOlRQr5Kund5WRwlKO1JzobMsXZBee6JwyLwSgV8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921043;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-ThriftRelayHost:Received:From:To:CC:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Message-ID:Date:Content-Transfer-Encoding:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version;
	bh=kVn8t4HP2C/Z4/LMAXdXh0h926APw0xnfGAmtcqSX2g=;
	b=W/M9XB+mnlZVttlVqWpBFMSAnbU797aS8vlN/QXqLYg2N/an3jrf+xf2m3C7/ENUcAjM
	 KweBDSronrSPH6fG/nX0o+gWJtoiWMrHCRPXf9zcguVTB35A8DvS2I0Clc8Q2m1gEXnGR
	 TyB+lU5D51LP8NsbuYcwLXk6SEsDJSFCtKhehkUxoIvNxJuu86GNuaQ91OEAe7VfCyTSa
	 lihfu4NavIaFHbtoKNc6So+1QmmfcQU6tUkKYc2V29mmAtEG4VPwSuv4AEpaPvvNPh4wN
	 G0vxDmI8DGaWv9eI3opx9ibcpOkksSDKIUGDY8XnDvZCilLJzSmFCl3MMmccSgyy1Og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=AbwoMahi;
	arc=none smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D42F606A31A
	for <linux-security-module@vger.kernel.org>; Thu, 10 Dec 2026 16:44:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D42F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=AbwoMahi
Received: from pps.filterd (m0528009.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAAkDe0008413
	for <linux-security-module@vger.kernel.org>; Thu, 10 Dec 2026 08:44:02 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=kVn8t4HP2C/Z4/LMAXdXh0h926APw0xnfGAmt
	cqSX2g=; b=AbwoMahizM8pYkS1B3LzGIwa6tNCZri0dGazR6F7I7AnTbtk+Y+OF
	F+THCsYBXlKAgMaGx2TLhClq76u1KssQOcv4XxyoOxiJxeCZwIzfkgQDWkmgQrpK
	8hWevkQpM7T/NOEy+YefXPoCIYTC6owGzogopBxUtZrZXHhtyS1Dn5exLGd8IjDp
	L9YR0bEqn6xUSDjXqXbmdS28dPXM8X387RwkQLpTu9A/x45gLsWth3FeHHyesbxC
	r7P+D8eRLNumcozqLXqa14r+VgYI/kDjdjj/ghEEUSi8D05HX5Q2FnjlEqNtif2G
	c01nBbXNczTKuPw+BnjseCmGVSLl0i3mg==
Received: from mail.thefacebook.com ([163.114.134.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jftm6j61n-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-security-module@vger.kernel.org>; Thu, 10 Dec 2026 08:44:02 -0800 (PST)
Received: from twshared3824.54.prn1.facebook.com (2620:10d:c085:208::f) by
 mail.thefacebook.com (2620:10d:c08b:78::c78f) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Thu, 10 Dec 2026 16:44:01 +0000
X-ThriftRelayHost: devvm45918.cco0.facebook.com
Received: by devvm45918.cco0.facebook.com (Postfix, from userid 235578)
	id F3C8E31511105; Thu, 10 Dec 2026 08:44:00 -0800 (PST)
From: James Burton <jamesburton@meta.com>
To: <dhowells@redhat.com>, <jarkko@kernel.org>
CC: <keyrings@vger.kernel.org>, <linux-security-module@vger.kernel.org>,
        <sashiko-bot@kernel.org>
Subject: Re: [PATCH v2 1/2] keys: Check keyring restrictions for request links
In-Reply-To: <sashiko-outbox-261571@kernel.org>
References: <20261210155852.2962043-1-jamesburton@meta.com> <20261210155852.2962043-2-jamesburton@meta.com> <sashiko-outbox-261571@kernel.org>
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Message-ID: <20261210164400.F3C8E31511105@devvm45918.cco0.facebook.com>
Date: Thu, 10 Dec 2026 08:44:00 -0800
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: fjeneDIVE4F6ni-QUQCTBlrI-jnv3KZi
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2NiBTYWx0ZWRfX5cVWk6uRYix+
 xP6GZcVNm5Ia1nbiCIJtai6gnsUFO1C6Pr2guLvzag+01Y7YRLCS2a15fg4yFbtNyZQX/r9Sh7o
 cnXU5qgAQniBu3YiTWUG4hTXxTCmFZY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2NiBTYWx0ZWRfX9Iev9GbEtgr6
 qLfzoIxXBk81FecXZVVG99zQVgcS4ZX+3MouEfF0cjCi2vnwVPJ7s1+DIwlzAAQsFi8u43PXPDH
 IesdP1JYjdeplFuJgSBuJJwWR8jstcqyY8mcEFdfLpFImb51NRrEY5loWuTrao7EBRYom2KNQXp
 dt1Rjy3N2aOyb5ft4OiBLlIHXNSVDQDjHDyb0GAo/TOaTUQxVKHI2c50GG8LfLYYao21Ogy5iF5
 bHHHKOwRRvmeK/QqN+GS4vIIfSQJ/5c7XuV1RBF1nzBoj7Au58eCxhrhjuXWoJg/VkFMpr2rML8
 eCus0gtzxrxPRxeEOMRSKdrbtq0iOCOXBO8Twh5/T6UpbR7gpOqBcnxe/yGIIB/09Og0YP81h2r
 Le6oHuhXhHG7eaJC5PmWEDaZMcU27SxjPdiXlOjq7ElOxAz2ARaFdVqcHOcpYjwto7NJMhWoqTR
 S7t7qBTI01zLij7GClA==
X-Authority-Analysis: v=2.4 cv=KbpHIgYD c=1 sm=1 tr=0 ts=6b1ad6d2 cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=7x6HtfJdh03M6CCDgxCd:22 a=U_y8lYiYyhHBU5rMqhb2:22 a=b-_4pLrCKdM1zEIlSvYA:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: fjeneDIVE4F6ni-QUQCTBlrI-jnv3KZi
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01

All five points stand; I withdraw v2.

The first is decisive: an upcall that instantiates with ringid 0 relies
on the construction pre-link, which v2 removed for restricted
destinations. My guest handler instantiated with
KEY_SPEC_REQUESTOR_KEYRING and never hit that case. The
uninterruptible wait is wrong on a syscall path and the helper deadlock
follows; the -EINPROGRESS sentinel collides through
keyctl_reject_key(); the unlocked restrict_link read races
keyring_restrict(); and skipping the pre-link costs request coalescing
for restricted rings.

The finding stands: a requester with Write on a deny-all restricted
keyring and on the protected key's serial can, through a failed upcall,
replace the protected link with a negative key, because
construct_alloc_key() publishes the construction target without
applying the ring's restriction. The reproducer went with v1 and v2.

Which shape do you want in v3?

(a) Refuse construction into a restricted destination:
    construct_alloc_key() returns -EPERM when
    dest_keyring->restrict_link is set and the key must be built.
    Callers wanting it in a restricted ring request it with no
    destination and link it afterwards with key_link(), which checks
    the instantiated payload. Smallest change; unrestricted rings keep
    the pre-link and coalescing.

(b) Keep the pre-link and make construction honour the restriction:
    record the restricted destination in the authorisation record so
    instantiation, including with ringid 0, applies the restriction
    before the key becomes positive, and have failed-upcall negation
    unlink the target from a restricted destination. Keeps requester
    semantics; more code.

I lean to (a): a restriction callback needs a payload and a
construction target has none yet. I will implement your choice, with
the reproducer as regression test.

James Burton

