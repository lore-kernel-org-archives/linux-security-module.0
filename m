Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.145.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921061;
	b=JgAkc3CP06ZdA0R8+nTlbWWLnVVFShkoU2V33lX/ewvFZZp1qb/6ai+aIPXNSSK/BJvJ
	 o5Bv/tn2wCBOiEpkuhieXP344pIfHjfe/4AQ83tuNV7oPVsOZHCY2gMTLw7x50V0idrW3
	 MwhNJ/wMs1zDBUNtsPuWc8uBWyyLylT7+sLBKt6RZrBtWzqHIFIcj0iEVj0g3GwtE/yFP
	 3IiKwKw//XbXvsu7+HUoAdvKeNO+TFk6YuMJEss5nlu6etFmjyPVnXx/JxJjnrWtQ/4xd
	 pGDkFOAfzNdfyBCogdzQDsZAwka9uiCUd04T7nMj0PmYKOr5VHBqHeI8JL7g9SHEZ1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921061;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-ThriftRelayHost:Received:From:To:CC:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Message-ID:Date:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version;
	bh=q+LscFwYsPeuoFUNeUnu4WmYpTYLK2oCTde7sUWqr5w=;
	b=a1cz17R0bfzx5NM0wXnvyX5NuLe4BJwdDpltN0Hi4Nka7Oieg8ftEDtd3Z3rwvHwfu3f
	 mFZATtgfZDvwlmC4hqN8zyDI8mpUHr03hVs9JrXxDFvMXx16Mr9twZ6Rf0U/jQj779Ln8
	 N7VJMHOUD8sxxHV5DDw8+tYtS+V0GA9DKwKjNJXiuvKlH/bkFSR+TSeOF9xYy8vKTQdUK
	 RkK3k3waw4cvppaGLGjA+NntOhJxzJULHuQlACQyAlnlg7kVkXlAGvShFpHg4OJ0+URqo
	 l0L60O3vH5CmNhW9EfHl2Pumz0Vxw720NjCUBMT6CtqLsQ3nLWFIwexXdFov6cVRVgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=mRdBA6PS;
	arc=none smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B70D1606A329
	for <linux-security-module@vger.kernel.org>; Thu, 10 Dec 2026 16:44:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B70D1606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=mRdBA6PS
Received: from pps.filterd (m0528007.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA474Z42736859
	for <linux-security-module@vger.kernel.org>; Thu, 10 Dec 2026 08:44:20 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=q+LscFwYsPeuoFUNeUnu4WmYpTYLK2oCTde7s
	UWqr5w=; b=mRdBA6PSSTkTZ6g3+YyhnawkMoAdOyu9ECL+InejuQxk8sA8wCwqa
	qJELk9g7p4di2669J7gK5daQwn7c2vSn1GYA8+IhX75AFD9wl8g9PtRpr+nz7eZF
	dCIMKzfpfv7VFwDEaXKVUAKB7AKfaSeVAueuxMcegKgJRTzp5mGjHcLeuGtDFrwu
	96QZVcnLjaAdadRNkhY6zXVekiYicaNQDOC/VmbCHq/OyDN0fH+/YFDXv7+LsW7U
	VfJI4Q7RFflfbGyTw4XOd8m50IRxK7KoTe1WRvCy3qeRFoPv6rpurxykQxfJWZlM
	DUrSwUKgRMbblMpAxj2QyfUKD/wm6JWdQ==
Received: from mail.thefacebook.com ([163.114.134.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jffvswebt-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-security-module@vger.kernel.org>; Thu, 10 Dec 2026 08:44:19 -0800 (PST)
Received: from twshared43513.53.prn1.facebook.com (2620:10d:c085:108::150d) by
 mail.thefacebook.com (2620:10d:c08b:78::2ac9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Thu, 10 Dec 2026 16:44:19 +0000
X-ThriftRelayHost: devvm45918.cco0.facebook.com
Received: by devvm45918.cco0.facebook.com (Postfix, from userid 235578)
	id E187B31511575; Thu, 10 Dec 2026 08:44:18 -0800 (PST)
From: James Burton <jamesburton@meta.com>
To: <dhowells@redhat.com>, <jarkko@kernel.org>
CC: <keyrings@vger.kernel.org>, <linux-security-module@vger.kernel.org>,
        <sashiko-bot@kernel.org>
Subject: Re: [PATCH v2 2/2] keys: Preserve active user key expiry across updates
In-Reply-To: <sashiko-outbox-261586@kernel.org>
References: <20261210155852.2962043-1-jamesburton@meta.com> <20261210155852.2962043-3-jamesburton@meta.com> <sashiko-outbox-261586@kernel.org>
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
Message-ID: <20261210164418.E187B31511575@devvm45918.cco0.facebook.com>
Date: Thu, 10 Dec 2026 08:44:18 -0800
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2NiBTYWx0ZWRfX1TZVnkjwtMcx
 YmONVd2Wj67bmGFyqBxCLfCiaSB55QzPDlu57ZDoTZ+2Aw3A4TroX1qIr5IMsCrO+JDLicCJr71
 hL6R3pSuZKfEJmZpbobXcPUVm+IDPWFBNiwmGL1sTV57nmFVroi3sa9RXdBw97vE+E/RKxqE/ur
 Mp3xqYR+TbNuDrYwokGpqrt1w5F0RrrG+HYenKuaVEMlZleagRNdNQwDhacOov3kSuy4nXUmfK7
 XbC/UppKX/1rPH0DxOfcM8ZsPGnd+oH7ZfuLfrTvA6hqynx2nWTFnW21zTayobTUqiqHYPtkp85
 jzjfFW4RjT3H+lFYUGDaXV/NP+fsCbSoKEo+pmUaSFN9khy40zkGGetcqPOZlzxD87LmvFXMxZD
 ordbYO5sJGCs+ZNeT+zGCggIOdyW/7r9GzzynmdPM9JvGkvyxdClcmdNXWuy85wgIQWPopaQZbl
 X8slSS62odDmmB9yv/Q==
X-Authority-Analysis: v=2.4 cv=eZao7LEH c=1 sm=1 tr=0 ts=6b1ad6e3 cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=7x6HtfJdh03M6CCDgxCd:22 a=4h92JMTCafKA-fb_NiOh:22 a=T5_ncJVshO4VkMJkCeIA:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: wAejuDk96-dtmUoPk9wsZAnIBYJ2KHDT
X-Proofpoint-GUID: wAejuDk96-dtmUoPk9wsZAnIBYJ2KHDT
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2NiBTYWx0ZWRfXw7p7WCyrkxgP
 peplGEbnqTo7GECuhoIIRV4mB3RUXAaIt8GDrSNv4exNjOuBxfbEFbjOC8qOMVvk/gKn67ieN6J
 iY8JE05Ly0vrFnyksCxcI5AKPQNWXxE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01

The two documentation points are right. keyctl_update_key() looks the
key up with KEY_NEED_WRITE and no KEY_LOOKUP_PARTIAL, so it fails with
EKEYEXPIRED after expiry; only add_key() reaches an expired key during
key_gc_delay. My guest run showed exactly that, and the core.rst
sentence should have said so.

The two medium points matter more: together they show v2 serving two
contracts at once. The documented contract is that an expired key can
be updated back to a normal state. The one I meant to enforce is that
Write changes the payload and Setattr changes the lifetime. v2
preserved a live key's expiry but kept the documented revival, so a
Write-only holder can wait for expiry and resurrect the key
permanently through add_key(), and the boundary race does the same
through KEYCTL_UPDATE. Both defeat the separation the patch claims.

Two ways to make it coherent; I would like your view before a v3:

(a) Treat revival as a lifetime change: in key_update() and
    __key_update(), under key->sem, an expired key is updated back to a
    normal state only when the caller also holds Setattr; otherwise
    -EKEYEXPIRED. The same check under the semaphore closes the
    boundary race. A live finite key keeps its expiry across updates,
    as in v2. core.rst gains the Setattr condition in place of the
    sentence the review flagged.

(b) Keep today's behaviour as the contract: an update by a Write
    holder resets the expiry, as it has since 2.6.12. The finding is
    then a documentation matter, I drop the patch, and the reproducer
    records the behaviour rather than a bug.

James Burton

