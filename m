Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.153
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797975659;
	b=VFl000nXysZZZ3KpMguLA31CGbklnMC+ad6xZOYakJgG+Ut/BPHpMrtBLJUlgXYWTrz4
	 y+mKeIE2yrDk00LzVRj3JDw+zauOxP8q7TK//nivNH4fJhE7opZgmWIt1F+Q0Jhy1IipV
	 NLVTzmvgR+w/A6qkm+PQM1NL+c35uriR7/Mh0f2nKC4kkc+npxd1qqAXLkDXozjCB0wGU
	 o38FB+g9Ebgi3QtGrmpU9s6ASGSxJvRCAlLNrDGu7REgw1CM1EZfq8uNv/GTmapiM9Z7+
	 3ruXWFvWwF9bnaeFEDnzMOS6cSHlyNazzss8M3GHtXcdDd6WQirD0HPIiTOL2jvbJ+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797975659;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=R6b/sFGg0mO1U//uMkeaNhdPhr6m+8uxyR580I2ckig=;
	b=ffmBHB2DHaH5r59jab7iwlVyFnPBVZlzOr1kFqgZTU38n39qHjEta5a52TgCCHNw3pVV
	 WJaKVJHN8s6Q8h0NU3mBtOW/YT930VjJOK4gkGNQfXcYCIjvhHn8tGNzdcEaD98bHUtRd
	 8fyfS7hMLWF2VDVjLExAT8qcVCyn1oZaOH14DMVDfMCnX0nB2ZL7dYDhR6OBJvvFpIjrd
	 qQCnrVCnhCxEYSkLDwHrFJ0zPnhNwNxxVrARqqGJa23/0eOp4oKtMQHrvhsXkv/4TVKd1
	 BMJqQ3PUe2a1aV+ulF30WSeKuBE7tpJINZNljIxq7x+6oKrOf6/rx8kNyQlQ29l3vtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=maowtm.org;
	spf=pass smtp.mailfrom=maowtm.org;
	dkim=pass header.d=maowtm.org header.i=@maowtm.org header.a=rsa-sha256 header.s=fm1 header.b=XwPcUVUP;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=aE0ie4+v;
	arc=none smtp.remote-ip=103.168.172.153
Received: from fhigh-a2-smtp.messagingengine.com (fhigh-a2-smtp.messagingengine.com [103.168.172.153])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98CFD606A31A
	for <linux-security-module@vger.kernel.org>; Tue, 22 Dec 2026 21:40:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98CFD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=maowtm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=maowtm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=maowtm.org header.i=@maowtm.org header.a=rsa-sha256 header.s=fm1 header.b=XwPcUVUP;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=aE0ie4+v
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfhigh.phl.internal (Postfix) with ESMTP id DA86714001A0
	for <linux-security-module@vger.kernel.org>; Tue, 22 Dec 2026 16:40:57 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-06.internal (MEProxy); Tue, 22 Dec 2026 16:40:57 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=maowtm.org; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797975657;
	 x=1798062057; bh=R6b/sFGg0mO1U//uMkeaNhdPhr6m+8uxyR580I2ckig=; b=
	XwPcUVUPHlX9cteA9++Ns8Iw2bXlg0BOcV7gCFE/z9XGj7ysTDIBhNsuO1qkY9LN
	/Sj8BMOYsb1U1dptyAeK+UON7S95dooufX6EN2MHCsCFbid8SGJD1GQl+Cmrinjr
	/QcRFjSqKRIBLbRMqafx98Db0CasUp6K8mBBIc3uzD5DpAafVTL1vTV4YRJG/g2B
	c0GMQGEeSgjAO8k/ZBhKPr3/cU1n83xJ3TNbYdXQe+yPrJL1KtmIULilbt1R5r5o
	QJ/wHW15qLa2XWrfYVdmZzH6h5lYarMbYFpKh/mJY9aJxZAQ/1FkguzTQKUP0c8d
	M0vSQUjBubDKNvF9RYycjw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797975657; x=
	1798062057; bh=R6b/sFGg0mO1U//uMkeaNhdPhr6m+8uxyR580I2ckig=; b=a
	E0ie4+vPvqailTWqOY3mmriGBKZOcyUTCoAdAqd5hbVc9rAIZaRFtWSWfKJgXNvh
	6RNo1SvmN0mr3GSsp8XmTDNCYetYtCtq0REPctyPyPYB+xTnrUZAKBqC11tOolAE
	7TFKmx5N1Ckh7mRJkgkZh6Ja0NzyidRFE2sZx1g2qs0NtiOxmloVcd9wKQVhHJue
	q8JM1XqMAS3M337v4+Aok6LxFs8c7iqqQtClY4XFfTSxyZxKXCYtR3TjTneEdGJZ
	ut1q/NuAp0xQU/wdgt0FbNudOWVxBama3ZCOnMKWPAyFUouZN9n+cCfOcFWqa0Vy
	ZXdYnsq7os/41kqKnIvCQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=maowtm.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797975657; d=maowtm.org;
	mf=PG1AbWFvd3RtLm9yZz4=;
	rt=PGxpbnV4LXNlY3VyaXR5LW1vZHVsZUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:EI+Ujg6auPKWYSxDZsHOS6rUl3XO7gVgzngo5M7ILJh/2Ym
	eIwbdnO2U/jI3k/w7EkqC80ATMc5tkvi69f3afWmgqnuuDxnHZfPJeCGat0LOBJ1
	U5bdYQoQ89ZfCSRixZIK+4HZqYbNQkYofqyRI8ekHf7Usaq3X3TkxYKdALqia6rK
	zc4T6L15Ndm0NFd41EqXeHDYAkZ5tOJpvudAUmv9ZDifDtLgj+d42IKZLAHfZiQU
	KG8O5ynhg44z++PPBQcOqIR+DD+zy9U30LpMYy0cM+ABhhsxh9j06PK7qqW119Ha
	tGTrBAZB1A6KNsZrqTBy0GGog6HGJIYho5kIwjw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=14;
	hn=cc,content-language,content-transfer-encoding,content-type,
	date,feedback-id,from,in-reply-to,message-id,mime-version,
	references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:BXVEe3+5svw7peAZ9i4v8tpgg+pTh5amNj4X/m1KTe8=:9uZHkNIQyP9b/iBz6QvN0zllHw1ym+chU+zoSxg5614=;
X-ME-Sender: <xms:ae4qa_ZAYjc5_EvA2IBGZUi3gLQng93XnbO4vxU6PuJoL6nck8WjIQ>
    <xme:ae4qa1STJy1xSB7NN42kI17yXtoIf1gqROsLW27qEkzxHz1keFzKMdyhmysymt_BN
    ZiqELyY53xAHIuYtXGTDA9iImd5Z9mbAArTEwSS7gRp_D0Nlv4NXfI>
X-ME-Received: <xmr:ae4qa6TFuRQxjoL-kHkq9mFGqVCbRTXc-nhQOPt_E1hbquKvuJj4V2Yvqfif0U-tO4Dju8--R7ysfw4MZA>
X-ME-Proxy-Cause: dmFkZTG1TLDYBiQWRu4waZbloopocNU6KDIFy3qtCfyk8zn5pussD6wk9h993RvhEmkgwc
    VT2MbAq/YQPXFTrVxaPE1C6kT66/+H5LQPZ6N84NYp/B1+TAuNP8SesmLtVezGtIr0Dw2j
    NnDoXF8TK0j4cjJRnQ8rzZz55jXA4w0QDssLHceZTUkk3PKZr4TFkIGzB+RYHD1dJilPXs
    UKLeaDbuusLxsAPK8uSsXMAhr6SW+joZYFDjuXx+VaQHMUyrR9T9kyHYO9BZ2G/9xq5tGi
    n+yp1wf2BolKYFmfA9qIk25jnOV3N+pNuCUnCWEnRr4iLpDQrVrFvZxT3hYiXsZNNi4Sjb
    ntS49dmx4K58ymCxrT8HB442nkIWV3Y2kc3pOxr8xLeEAL1u9PtyntlsABebAyFTLDGHas
    tQVASfFUVgwDclowwocCOmFbkDB+NNi4H2zh3XAXb5gWUcqKxIYs59Fz/c4tFrcnqfWFpp
    zG6FkryMkLIOAPSZFCxDJ+VZOx09ZpjmFiJIXJEX9c5FeMwzwymm6lsO4XwXKjBamZwXhJ
    6AeDxgi9Ttfid1+J7e2+LQVvqhseeUm7ydpGJos6VTazvFIK5eyMDYHu1uXAkwu4OAGa/b
    xjMctdA8Oe1KUih7BnqvZhP79x7uSnnwxhgbkajMTJS+98EWYU2YevVcz55Q
X-ME-Proxy: <xmx:ae4qaxSpe6vrTB6HMjfV7gH-8KSdoXjtFoAMpBmcBPZud_3v5nlAYw>
    <xmx:ae4qa36yFImyrhpb_RpGyoqQqUrPWtch9mGTh2gD-Wi1cAS968WRAw>
    <xmx:ae4qa12NUco0HrE9s-_8XwNXYZp1J-jOqw9GMoh6hckhP21VGpPbDw>
    <xmx:ae4qa6AGsLfYaa7grjGJw0arMlYNGrutHcONHu42jSm0hurpoGfoXA>
    <xmx:ae4qa0VLrU1C67pjQvXcbNECyzGJz4fXA2XgvEyspGKH8ReysRYDIi4S>
Feedback-ID: i580e4893:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 22 Dec 2026 16:40:56 -0500 (EST)
Message-ID: <8b9e78ec-9a98-4af4-b369-e76a1728e0e3@maowtm.org>
Date: Tue, 22 Dec 2026 21:40:55 +0000
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH v1 00/19] Landlock: mutable domains
To: Heath Luke Sims <sims39@hotmail.com>
Cc: =?UTF-8?Q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>,
 =?UTF-8?Q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>,
 Justin Suess <utilityemal77@gmail.com>, linux-security-module@vger.kernel.org
References: <20261221145202.843816-1-m@maowtm.org>
 <SY7P300MB019881A0702F3C98A2D86084C158A@SY7P300MB0198.AUSP300.PROD.OUTLOOK.COM>
Content-Language: en-US
From: Tingmao Wang <m@maowtm.org>
In-Reply-To: <SY7P300MB019881A0702F3C98A2D86084C158A@SY7P300MB0198.AUSP300.PROD.OUTLOOK.COM>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Heath,

On 12/22/26 04:35, Heath Luke Sims wrote:
> Hi Tingmao,
> 
> Thanks for posting the RFC and directing me to it from issue #26.
> 
> It would be useful to document the relationship between domain identity and policy changes across LANDLOCK_IOCTL_COMMIT.

I think we probably should not consider the identity of the domain to be
changed after a supervisor policy commit, although like you suggested, we
could have a generation number, maybe we can emit this "policy generation"
from tracepoints and audit events.

> 
> I would also suggest exposing a revision or generation number for committed supervisor rulesets. This could help auditing tools detect policy changes and associate access decisions with the relevant policy snapshot.

The need for a generation number aside, for change detection probably trace
events are the best way (but these are not guaranteed to be a stable uAPI,
so can really only be for auditing / observability tools, not arbitrary
applications), I forgot to do it in v1 but I can expose an event for
supervisor commit (like how we have landlock_enforce_domain, we could have
a landlock_commit_supervisor event)

> 
> As Mickaël explained in issue #26, trust must reside in the domain creator. My suggestion is primarily for auditing and observability.
> 
> I'm investigating these requirements as part of a new Linux package format, with AI-assisted research and review. I have not yet tested this patch series on Linux.
> 
> Thank you,
> 
> Heath Sims
