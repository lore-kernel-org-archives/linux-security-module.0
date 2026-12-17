Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.141
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797521682;
	b=FCX5xqHANdojI0PoWjTO/sqQU1N3snfMwTRGTfTjgxGxPY2jGq0TqScp2vDvP8+r4SOe
	 NlDAaaX+XWc+Oae//uRdVuxp010hjSWrP7RBBXGl4MT+VaS9lbZka+Xh2vl68rSaWc8W7
	 tqcbWprWuDxRoLEcneLZriFB/dNu17nFTfQxRiBrWK9TNUCVckSYtoxfHjfIus1qVLp/c
	 bmeDgoOm2qicZIKgkF163XkmuTwyQWYOPCVao8K2D8xOFYgRiT9DGgo48552Z0qObTR9h
	 +zwfNKqW7WVX+G/j3htNsj7NyERdU3tioVQFm2j0KiEHkftCGTQa5i7mnPoaHyvJyTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797521682;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:Subject:
	 Content-Type:Content-Transfer-Encoding;
	bh=rWW/a7vtVFvoIEGbzcb8Pa+sHYCrGUWv8AkUg+hvvTM=;
	b=xGqdMDSqfMgZxCCHWXPBI+5yD13jgbUyihTTOUd5U6dJP+yRFrSfpgaNWyh6THV5Ahqe
	 lHLLe6tjIUr49IuEz0/sSnJEwwmaLsp73e01abPUpfTp6Gg5JI2s4OX7E7YTszI55aJPz
	 I2GOxz2CX+FnbTQ7i/2S4slr1mgYDtL5RBZKsCo0W1+FqGu0yE5IhqX0zqOranvHDs1jM
	 JCQT7BLwvcWExP9vXqNULpbKXPhHgl0z0MCdQT+3hBrOVKf/AlfghXZMuhox6Hf5njJvT
	 TyPLOlvYF8X7XuFqSvKgXmH/++0RlMuApv4fOkqf61KnU2mV8FaQ/ZSY4gx/Z/9YoHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=etwfm9+5;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=OTjDfeS2;
	arc=none smtp.remote-ip=202.12.124.141
Received: from flow-b6-smtp.messagingengine.com (flow-b6-smtp.messagingengine.com [202.12.124.141])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F913606A329
	for <linux-security-module@vger.kernel.org>; Thu, 17 Dec 2026 15:34:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F913606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=etwfm9+5;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=OTjDfeS2
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.stl.internal (Postfix) with ESMTP id 1D15E130057B
	for <linux-security-module@vger.kernel.org>; Thu, 17 Dec 2026 10:34:41 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-02.internal (MEProxy); Thu, 17 Dec 2026 10:34:41 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:message-id:mime-version:reply-to
	:subject:subject:to:to; s=fm1; t=1797521679; x=1797525279; bh=rW
	W/a7vtVFvoIEGbzcb8Pa+sHYCrGUWv8AkUg+hvvTM=; b=etwfm9+5ecNjdBsUQy
	svL3wmmZPV9TRD6oYz8v0BFyEAt6bMUcSneIyuYAWOWM94eaGmScc8I/Ij+QjC8w
	TijKFK4OA0a6NdoDLxU9dx+t59Pn4zjo/fz5JXLrlAyLb3Ivtv0tOJ8E5+qtSShi
	yCWH5LKh3KfmkvnWThct9GYMBTl8SZXzGtNrmqg9vK01Dfi9tFMjGbaCs81py8tA
	tSoeBxpN0E4Oli5gubeBviEbn1Gd8Jx/ZNXdkuj0I93CX/mmjF9sKHgCWrBFdCdt
	YsBHv8PrM7NfN3Uv9uSongVncg9YbGlHOlOWAfSDTfIJ/dkiFuSt+ztkTo9nRuFn
	zU3A==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:message-id:mime-version:reply-to:subject
	:subject:to:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
	fm1; t=1797521679; x=1797525279; bh=rWW/a7vtVFvoIEGbzcb8Pa+sHYCr
	GUWv8AkUg+hvvTM=; b=OTjDfeS2EhqKMcXJCEH15ntzaOKV+mxqCxCphW8U3HDd
	6KLTD/5i33A++eUSBSU+Zrr1TnthKlcwesYLlixLVtxPcIj9/1e6Ugl5YJK6a51q
	yDSN6GEimFe9OQuYcCaVM0TgXX+s/oTLp6pOD5NP/o4EudzB5ASl7cLwlAUdeCwr
	imIKUQ+Pd2IkuQYw7GF6Jbj3lYwrF4CfdwWHSD5DFV2+w+WaTxwyrVbNNiMA7HBm
	3df2S89+WV1/BMcaM3TOvd91urcYN0EAi/Lz5GascCMYNEo3FOHX76iygQ1HwrsY
	boZKqvgZIv2JMwGUeir/tocNlUP8O5MOU4WHMEMycA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797521679; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PGxpbnV4LXNlY3VyaXR5LW1vZHVsZUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:av8u9xeDZGDcWpdAhgRbSGJHmGTDVA3VubkCCbXuiEZSuHC
	JoaZarLE4j9FpY1gQU/L8BY3XX4cBg2dZHOPNkjutCb1WOHDS1h4o7N19NXxS7l0
	UrGJFY9Cps5SvaOpTXcNNttdxZRIN7EftenUYFRdqgOUCq7bZ2p9l6FM8bp5sbsn
	BcMhtPlz8soiLRi1o9fCrbkU2dUz5Z/W37ZLRcGF9Ipldmv2+27IJaHQ1j6CBLXr
	9PtNVk8YVzFJk9H6Wrjf8P3YzyJpB01q9a3rELW869twrNCbR1mj/WfL5v7/71f1
	vlvmQK+0xKdzk6mTUpZ4yh2fYIeG4A5+S1as+Gg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=10;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:fVjqL0yei1NR7sI4XaH2atmJGOB4BPRuuvSJ7PGWRes=:cWO8PLMAgNi24h438vCweCnOSgV0N0CDzX7OjlJNmqA=;
X-ME-Sender: <xms:DgEka0J47JVabCULPbXwQTqsYZ8ookPDJhNTAcMTLi_Ricj-K055fw>
    <xme:DgEka-9TIT6xE7ToABHGWiudHs7Srm2q67UKGxACYtYnII6wsW3sELy9MN01IhZ_n
    MPdGjYLitfxVoZkGWNPmXCsJEYKrtRddemd_MIft1O0EewnJlf-yXxS>
X-ME-Proxy-Cause: dmFkZTFIO4NoDTzbI9rPkRMdv6bUaClHzrPTyoPYeDADvvXhxLHvQiXP4yGZQcS44wrrOt
    n//lya9Rdk6bG2yI2OpF2MRfRxQFv+SBhPe7UVYUOxfzSEJVjOJXdrx9rlu862WPlPQJvU
    tYS2tV42BtP4qwc1P0+XlAAMMv6LjlEg+K2EaKBNyzgTsTY0jGsI/3b6+WziLAzf8f47UH
    sNoW65FYb3pbXjozjD4tcoLxEC+EqGqjo77QDksnCFc73mDHw7je23rsjJNfi4t/FW9J2W
    jWtkg0BWWMKoGj+6myzVgZBrmTR5RHDZoa2S2+6p2DJUn6QessTjwX5PxxjLMsL5PrT0g2
    jwAYd106ccWtRzvVgSwBms02ilOx+QlVCWLxTy+QLXpbs4J33HM2Ht0FSw3FlNoA9GIhma
    N2PifMAUX419ORG5aragJ5ySL8gHnDSgRP+R9xmAqghd892/cUOcBIOKVQkKI7FAv6vZBi
    VUktnAnQ5hwKOPSu17u+PzfUJSvV53qdeCVLGb2otOYSvzDk6GjvUwDIc7Q5ThVEP9fxbL
    Hy/YOkSyOPitBz2sFaJyVAt43KAAEmoT1sgIUdRdryRD5orCz5p+ezK49cPjvsKKKvT7n0
    cmvYZqS2Hh69UIfAB2LAXy6DNg1CAwZY7j8bhK8WTvLOLafrn1PTorbfw12Q
X-ME-Proxy: <xmx:DgEka_qtIQHCPNGiPw9D319X8CZSMopr1Kcyujtdmzjl6WNvEqmGEw>
    <xmx:DgEka8uwkhyOz3YVFmb4aQg01UAAJ-K6rD5bPghKeWbEC7C2cd-01g>
    <xmx:DgEka22AjVbM2aWUhBoXA0uQpwQEsLgKvJnaxx2ihngDgCZlFuGc7g>
    <xmx:DgEka_ETIL8y-fRXf5lYHOdRhp9Fu8x1Mvkd7bzY6Ozvyf3oL7KBzA>
    <xmx:DwEka8LXQnEirPLDNeE48gC4lqJ1Vr9S6POI4BYr_qHQOZTlDZQgS4n4>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id A901FB6006E; Thu, 17 Dec 2026 10:34:38 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: ARdU5FCJJ9eR
Date: Thu, 17 Dec 2026 10:34:18 -0500
From: "Josef Bacik" <josef@bacik.io>
To: "Mimi Zohar" <zohar@linux.ibm.com>,
 "Roberto Sassu" <roberto.sassu@huawei.com>
Cc: "Serge E. Hallyn" <serge@hallyn.com>,
 "Dmitry Kasatkin" <dmitry.kasatkin@gmail.com>,
 "Eric Snowberg" <eric.snowberg@oracle.com>,
 "Alexander Mikhalitsyn" <alex@amutable.com>, linux-integrity@vger.kernel.org,
 linux-security-module@vger.kernel.org, linux-kernel@vger.kernel.org
Message-Id: <20261217-b4-ima-show-ids-v2-1-815be5f27d3d@bacik.io>
Subject: [PATCH v2] ima: don't print the raw value of a kuid_t
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

ima_policy_show() prints the raw values of kuid_t and kgid_t, which only
happen to be the ids in the initial user namespace.  Use from_kuid() and
from_kgid() instead.  We have these helpers so that we don't have to audit
all the users when we change something about these types.

And this prepares such a change.  With isolated user namespaces a container
gets all the uids and gids for itself, and doesn't need a range of the
host's.  kuid_t and kgid_t get 64 bits for that, and the upper half says
which user namespace the id is from.  So the raw values don't fit in a %d
anymore.

No functional change.

Signed-off-by: Josef Bacik <josef@bacik.io>
---
v1: https://lore.kernel.org/all/20261215-b4-ima-show-ids-v1-1-ab25149a44c5@bacik.io/

v1->v2:
- Said what it's for (Mimi, Serge).
- No change to the code.  from_kuid() does a bit more work than printing the
  raw value, but this only runs when somebody reads the policy.

 security/integrity/ima/ima_policy.c | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/security/integrity/ima/ima_policy.c b/security/integrity/ima/ima_policy.c
index 2dc1d93aa768e..46e08a0bca667 100644
--- a/security/integrity/ima/ima_policy.c
+++ b/security/integrity/ima/ima_policy.c
@@ -2221,7 +2221,8 @@ int ima_policy_show(struct seq_file *m, void *v)
 	}
 
 	if (entry->flags & IMA_UID) {
-		snprintf(tbuf, sizeof(tbuf), "%d", __kuid_val(entry->uid));
+		snprintf(tbuf, sizeof(tbuf), "%d",
+			 from_kuid(&init_user_ns, entry->uid));
 		if (entry->uid_op == &uid_gt)
 			seq_printf(m, pt(Opt_uid_gt), tbuf);
 		else if (entry->uid_op == &uid_lt)
@@ -2232,7 +2233,8 @@ int ima_policy_show(struct seq_file *m, void *v)
 	}
 
 	if (entry->flags & IMA_EUID) {
-		snprintf(tbuf, sizeof(tbuf), "%d", __kuid_val(entry->uid));
+		snprintf(tbuf, sizeof(tbuf), "%d",
+			 from_kuid(&init_user_ns, entry->uid));
 		if (entry->uid_op == &uid_gt)
 			seq_printf(m, pt(Opt_euid_gt), tbuf);
 		else if (entry->uid_op == &uid_lt)
@@ -2243,7 +2245,8 @@ int ima_policy_show(struct seq_file *m, void *v)
 	}
 
 	if (entry->flags & IMA_GID) {
-		snprintf(tbuf, sizeof(tbuf), "%d", __kgid_val(entry->gid));
+		snprintf(tbuf, sizeof(tbuf), "%d",
+			 from_kgid(&init_user_ns, entry->gid));
 		if (entry->gid_op == &gid_gt)
 			seq_printf(m, pt(Opt_gid_gt), tbuf);
 		else if (entry->gid_op == &gid_lt)
@@ -2254,7 +2257,8 @@ int ima_policy_show(struct seq_file *m, void *v)
 	}
 
 	if (entry->flags & IMA_EGID) {
-		snprintf(tbuf, sizeof(tbuf), "%d", __kgid_val(entry->gid));
+		snprintf(tbuf, sizeof(tbuf), "%d",
+			 from_kgid(&init_user_ns, entry->gid));
 		if (entry->gid_op == &gid_gt)
 			seq_printf(m, pt(Opt_egid_gt), tbuf);
 		else if (entry->gid_op == &gid_lt)
@@ -2265,7 +2269,8 @@ int ima_policy_show(struct seq_file *m, void *v)
 	}
 
 	if (entry->flags & IMA_FOWNER) {
-		snprintf(tbuf, sizeof(tbuf), "%d", __kuid_val(entry->fowner));
+		snprintf(tbuf, sizeof(tbuf), "%d",
+			 from_kuid(&init_user_ns, entry->fowner));
 		if (entry->fowner_op == &vfsuid_gt_kuid)
 			seq_printf(m, pt(Opt_fowner_gt), tbuf);
 		else if (entry->fowner_op == &vfsuid_lt_kuid)
@@ -2276,7 +2281,8 @@ int ima_policy_show(struct seq_file *m, void *v)
 	}
 
 	if (entry->flags & IMA_FGROUP) {
-		snprintf(tbuf, sizeof(tbuf), "%d", __kgid_val(entry->fgroup));
+		snprintf(tbuf, sizeof(tbuf), "%d",
+			 from_kgid(&init_user_ns, entry->fgroup));
 		if (entry->fgroup_op == &vfsgid_gt_kgid)
 			seq_printf(m, pt(Opt_fgroup_gt), tbuf);
 		else if (entry->fgroup_op == &vfsgid_lt_kgid)
---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261215-b4-ima-show-ids-75961dd6fcc0
