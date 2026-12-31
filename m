Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798756775;
	b=VlxzXWzUpR/DzmWV6/woaDhejp0xwL6GJsmtFXWjB481x+2MQx7zn0HD3bv+B7LIo5zr
	 WB5ckCapAelIdepLNKmGcTJ6a1BkEZ2lXMfn+FWikBpBCRjcA9+YabC2+j/d/An5v6TZ0
	 qYyWZjlbt0KndZefPJgpxqw0rNz5IdOEVbsqAQu1u5Wo2ZpNz2zSGEgHfJKinQwUThQQW
	 j4HP9LlHartavPnB+em/3fyQQr+6wRPNZ1KCubNyY3iFZqUoU2n1r0IYf76Q/6qfqLr6j
	 eVEjs3J9dwivzvaaXK0ncIHZz42izpM/OvQyJZcA8fRySeGarSRxeuebY3JOutHDPCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798756775;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:CC:Subject:In-Reply-To:
	 References:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ugOUc9ZdYxXm843noxasGDfzxvBGpUuFtVWhmQ1QDeY=;
	b=XHzyPSD7/MusMVQZnNM97WVrLe5o2uckTbJYQLC1cpJwuVQPxvtzSa13T9X3Qgw9Flrc
	 pelzm4N1Nmp1cMaq+vQk/VkBAHmXPuOv5KnzY30hiypcqUWEOvK+YnNJTJbVCmThcWzKs
	 vqjrVdk2tVhn3Y9wf9MEl/XgyEBSI93vaBWv1ct7FH9e1r04MCpKxpP9JCjQNXGCRoP0M
	 IB/jI7x6C5xmte1Zr+PJDNEDEaiI1KeSO72qM2tUChmf3J+4IqRuTQ9bt1WqfZTpXeZb1
	 Oesm5S99+UE1ENZpwmXFZ/Yw45DKQCHAXY8fGx5Os3WXEVRZTR3h8lcE51UUzyTe2qA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=mAwSKcF7;
	arc=none smtp.remote-ip=95.215.58.148
Received: from out-148.mta1.migadu.com (out-148.mta1.migadu.com [95.215.58.148])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69E95606A686
	for <linux-security-module@vger.kernel.org>; Thu, 31 Dec 2026 22:39:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69E95606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=mAwSKcF7
X-Envelope-To: linux-security-module@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=ugOUc9ZdYxXm843noxasGDfzxvBGpUuFtVWhmQ1QDeY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798756772; v=1; x=1799361572;
 b=mAwSKcF7yir+T42bOIhne21f5Ik15CNLiXGIrmm6OCM6bndijPKNFmdCohPFqQDQvFBGOOpu
 CVRG43xi2AyoNVFZs3KrdU/teNBeTOSk5SLk4zWUNmM8e9VkOz1OoMNWPD0WRbEchpXJRyaqZ4r
 w8KdGIUZoiPfMSBx7oPvKUBM=
X-Envelope-To: linux-security-module@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id b9196b9f22a9029c;
	Thu, 31 Dec 2026 22:39:31 +0000
X-Mizu-Trace-ID: b9196b9f22a9029c
X-Migadu-Flow: FLOW_OUT
Date: Thu, 31 Dec 2026 22:39:29 +0000
From: Bradley Morgan <bradley.morgan@linux.dev>
To: Danish Khateeb <danishkhateeb03@gmail.com>
CC: Christian Brauner <brauner@kernel.org>, Paul Moore <paul@paul-moore.com>,
 Serge Hallyn <serge@hallyn.com>,
 =?ISO-8859-1?Q?Micka=EBl_Sala=FCn?= <mic@digikod.net>,
 Stephen Smalley <stephen.smalley.work@gmail.com>,
 =?UTF-8?Q?Ondrej_Mosn=C3=A1=C4=8Dek?= <omosnacek@gmail.com>,
 John Johansen <john.johansen@canonical.com>,
 Georgia Garcia <georgia.garcia@canonical.com>,
 James Morris <jmorris@namei.org>,
 "Dr. David Alan Gilbert" <linux@treblig.org>,
 Adam Williamson <adamwill@fedoraproject.org>,
 linux-security-module@vger.kernel.org, selinux@vger.kernel.org,
 apparmor@lists.ubuntu.com, linux-fsdevel@vger.kernel.org,
 regressions@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH_v3_1/2=5D_Revert?=
 =?US-ASCII?Q?_=22userns=3A_security=3A_Infor?=
 =?US-ASCII?Q?m_LSMs_of_capability_check_during_userns_creation=22?=
In-Reply-To: <20261231222639.161011-1-danishkhateeb03@gmail.com>
References: <EE1D338B-6727-40C1-AD95-4ADDC4967C20@linux.dev> <20261231222639.161011-1-danishkhateeb03@gmail.com>
Message-ID: <A65987ED-2928-47FC-B329-D5B2B9A7C619@linux.dev>
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: 8bit

On 31 December 2026 22:26:39 GMT, Danish Khateeb
<danishkhateeb03@gmail.com> wrote:
>On Thu, Dec 31, 2026 at 07:11:17PM +0000, Bradley Morgan wrote:
>> Huh?? What does this have to do with the bug??????
>
>Nothing, the fix is 2/2. I only reverted this because nothing uses the
>flag
>after that.

in the thread which either sarge or Christian commented on, I think they
suggested a user, a good way to not nuke flags, is to add a user. Id be
happy to review that


>
>> NAK. This will have a user later
>
>I can drop this patch and keep the flag if preferred.

See above :)

>
>Thanks,
>Danish
>

--- Thanks!
