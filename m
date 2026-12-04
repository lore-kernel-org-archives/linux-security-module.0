Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796378437;
	b=VcH3zYQSZb0EFKpHjXQB05xu0PYJT/R5zDzT6W436JbvL2xawr7EvH7UA4xgDWfYDnLV
	 iR2zv+hyliaDZctNYRPCVSP7ESCQV3yxdiDlgGadbIfCXk4PxNhwpp4IFEzRZKzE8LrRI
	 xCYRye56nvJI6JdOhpONnZXxd8XSkHcRcAYxbfJQOwg9qf6z03aljrko9Wrp+e2OZQ8kg
	 DKeya1r0KbfvhtWe4n45lVIIlLtT04DiV+ftOEjegNYu0aeHknwh3QrGHFv3kCnSKvOZ1
	 n7Ko0tJBkesOD4Hs0irDdoWwp+AY392cwk57M/cwwIZue6c80uAB25WHFYu8DTZnJKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796378437;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=Ri0WFReus3KzzoCtzav9Oay/XL+msghurQ1OpNI5sqM=;
	b=V/9Hu5JRprXjHevGQFQqllDJHNkMQEU9Kc4bWHREJuHZzRPXQj5ishX9lGhUOWVcmyLN
	 POSTtxbZUjcPnGrf2Gg6skUhKOxol/0bWX7OaWSZ3QxYQpL+wf2Ju33FQAxe+rp3Wtfib
	 psxDA0CMUpdhzYtMGu9b+0gBwR/7Bft8bIuDwbtInpFYaS/41BBNxVSReEubWqK103Nym
	 M2wmBtwb+gmHwP9Gq7D3As06VeiVirAI/8zBRnJ2QHiLyPsPSG1i9EfOXkVi0Zjxz3bFK
	 21IW9Dt8DETCfdjUt0JldZ1i/RgLGTrNnsMQGqrMrTMal43kkU0r71Z0gHLNKRW3UFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wyuan.org;
	spf=pass smtp.mailfrom=wyuan.org;
	dkim=pass header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=O3ar9MjT;
	arc=none smtp.remote-ip=91.218.175.70
Received: from mta0.migadu.com (out-70.mta0.migadu.com [91.218.175.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72F34606A32C
	for <linux-security-module@vger.kernel.org>; Fri,  4 Dec 2026 10:00:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72F34606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wyuan.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wyuan.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=O3ar9MjT
X-Envelope-To: linux-security-module@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=8xgokPAINrYaKp8Hf/yUkW20Givbcye1JLO6zaNZ+NE=;
 c=simple/simple; d=wyuan.org;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796378434; v=1; x=1796983234;
 b=O3ar9MjT/HqJ8lWhCXo1wajdKgrjiemc/+aQV5bIGed2EZnFYCX87SJFCWLbChzK3BbhNP36
 EhXwJ/E3Ad4y4fzdfyv3nNsAe1eLWaasCoCZLGkSpJWsTPfSa9G6M/DKaJXlL1wby1mfpuj9DpR
 VrNCojmGcjgXBcNlg+guoQgmLGHBvpl0fFqLQ+jP/JLMDPwEC5mAASuoXwYeOZdx3mCrM2XrVM2
 ugs6MvIpZN33GKPgmpfuYh4R3+Z9x2ieWTu38yQX/IkAQdg6WEuwieN5rAYdtSUfydl9EXFuRZi
 eDNKyBmWvCWUR3pZIs8dCCdQIWQCPakw5qdxyF8K5xpZw==
X-Envelope-To: linux-security-module@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 3c14896285d2d813;
	Fri, 04 Dec 2026 10:00:31 +0000
X-Mizu-Trace-ID: 3c14896285d2d813
X-Migadu-Flow: FLOW_OUT
Date: Fri, 4 Dec 2026 18:00:27 +0800
From: Weijie Yuan <wy@wyuan.org>
To: Yan Zhu <zhuyan2015@qq.com>
Cc: alexs@kernel.org, si.yanteng@linux.dev, corbet@lwn.net, mic@digikod.net,
	dzm91@hust.edu.cn, skhan@linuxfoundation.org, gnoack@google.com,
	linux-doc@vger.kernel.org, linux-security-module@vger.kernel.org
Subject: Re: [PATCH 01/10] docs/zh_CN: add LSM/index Chinese translation
Message-ID: <axKPO99n2n4Y6XxS@wyuan.org>
References: <cover.1781105672.git.zhuyan2015@qq.com>
 <tencent_EF8DF9217CBE27B90C58FE6419DF3D1EC50A@qq.com>
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <tencent_EF8DF9217CBE27B90C58FE6419DF3D1EC50A@qq.com>

Hi Yan,

On Sun, Nov 15, 2026 at 11:19:57PM +0800, Yan Zhu wrote:
> Translate Documentation/admin-guide/LSM/index.rst into Chinese, and
> update admin-guide/index.rst to include LSM/index in the toctree.
> 
> Update the translation through commit 504f231cda56
> ("doc: ReSTify and split LSM.txt")
> 
> Assisted-by: Claude:deepseek-4-pro
> Signed-off-by: Yan Zhu <zhuyan2015@qq.com>
> ---

Okay, I'm here again.

I suspect you missed this comment from Dongliang:

https://lore.kernel.org/linux-doc/895533d5-99d7-406e-acc2-1f8659075f91@hust.edu.cn/

which says please drop the "Assisted-by".

And then, since the title misses "v2", our automation cannot work well
[*], unless manually applying each.

The comments I observed were generally positive, do you mind review all
the comments again and set up your email config (or change one) to make
an end of this series?

Thanks.


[*]

$ b4 shazam https://lore.kernel.org/linux-doc/tencent_EF8DF9217CBE27B90C58FE6419DF3D1EC50A@qq.com/
Looking up tencent_EF8DF9217CBE27B90C58FE6419DF3D1EC50A@qq.com
Checking for newer revisions
Grabbing search results from lore.kernel.org
Analyzing 29 messages in the thread
WARNING: duplicate messages found at index 6
   Subject 1: docs/zh_CN: add LSM/tomoyo Chinese translation
   Subject 2: docs/zh_CN: add LSM/tomoyo Chinese translation
  2 is not a reply... assume additional patch
WARNING: duplicate messages found at index 7
   Subject 1: docs/zh_CN: add LSM/Yama Chinese translation
   Subject 2: docs/zh_CN: add LSM/tomoyo Chinese translation
  2 is not a reply... assume additional patch
WARNING: duplicate messages found at index 4
   Subject 1: docs/zh_CN: add LSM/SELinux Chinese translation
   Subject 2: docs/zh_CN: add LSM/SELinux Chinese translation
  2 is not a reply... assume additional patch
WARNING: duplicate messages found at index 1
   Subject 1: docs/zh_CN: add LSM/index Chinese translation
   Subject 2: docs/zh_CN: add LSM/index Chinese translation
  2 is not a reply... assume additional patch
WARNING: duplicate messages found at index 5
   Subject 1: docs/zh_CN: add LSM/Smack Chinese translation
   Subject 2: docs/zh_CN: add LSM/SELinux Chinese translation
  2 is not a reply... assume additional patch
WARNING: duplicate messages found at index 9
   Subject 1: docs/zh_CN: add LSM/ipe Chinese translation
   Subject 2: docs/zh_CN: add LSM/ipe Chinese translation
  2 is not a reply... assume additional patch
WARNING: duplicate messages found at index 10
   Subject 1: docs/zh_CN: add LSM/landlock Chinese translation
   Subject 2: docs/zh_CN: add LSM/ipe Chinese translation
  2 is not a reply... assume additional patch
WARNING: duplicate messages found at index 3
   Subject 1: docs/zh_CN: add LSM/LoadPin Chinese translation
   Subject 2: docs/zh_CN: add LSM/LoadPin Chinese translation
  2 is not a reply... assume additional patch
WARNING: duplicate messages found at index 8
   Subject 1: docs/zh_CN: add LSM/SafeSetID Chinese translation
   Subject 2: docs/zh_CN: add LSM/tomoyo Chinese translation
  2 is not a reply... assume additional patch
WARNING: duplicate messages found at index 3
   Subject 1: docs/zh_CN: add LSM/LoadPin Chinese translation
   Subject 2: docs/zh_CN: add LSM/LoadPin Chinese translation
  2 is not a reply... assume additional patch
WARNING: duplicate messages found at index 2
   Subject 1: docs/zh_CN: add LSM/apparmor Chinese translation
   Subject 2: docs/zh_CN: add LSM/index Chinese translation
  2 is not a reply... assume additional patch
Looking for additional code-review trailers on lore.kernel.org
Analyzing 0 code-review messages
Checking attestation on all messages, may take a moment...
---
  ✓ [PATCH 1/10] docs/zh_CN: add LSM/index Chinese translation
    ✓ Signed: DKIM/qq.com
  ✓ [PATCH 2/10] docs/zh_CN: add LSM/apparmor Chinese translation
    ✓ Signed: DKIM/qq.com
  ✓ [PATCH 1/10] docs/zh_CN: add LSM/index Chinese translation
    ✓ Signed: DKIM/qq.com
  ✓ [PATCH 3/10] docs/zh_CN: add LSM/LoadPin Chinese translation
    ✓ Signed: DKIM/qq.com
  ✓ [PATCH 5/10] docs/zh_CN: add LSM/Smack Chinese translation
    ✓ Signed: DKIM/qq.com
  ✓ [PATCH 4/10] docs/zh_CN: add LSM/SELinux Chinese translation
    ✓ Signed: DKIM/qq.com
  ✓ [PATCH 7/10] docs/zh_CN: add LSM/Yama Chinese translation
    ✓ Signed: DKIM/qq.com
  ✓ [PATCH 8/10] docs/zh_CN: add LSM/SafeSetID Chinese translation
    ✓ Signed: DKIM/qq.com
  ✓ [PATCH 6/10] docs/zh_CN: add LSM/tomoyo Chinese translation
    ✓ Signed: DKIM/qq.com
  ✓ [PATCH 10/10] docs/zh_CN: add LSM/landlock Chinese translation
    ✓ Signed: DKIM/qq.com
  ✓ [PATCH 9/10] docs/zh_CN: add LSM/ipe Chinese translation
    ✓ Signed: DKIM/qq.com
  ERROR: missing [12/11]!
  ERROR: missing [13/11]!
  ERROR: missing [14/11]!
  ERROR: missing [15/11]!
  ERROR: missing [16/11]!
  ERROR: missing [17/11]!
  ERROR: missing [18/11]!
  ERROR: missing [19/11]!
  ERROR: missing [20/11]!
  ERROR: missing [21/11]!
---
Total patches: 11
---
WARNING: Thread incomplete!
Applying: docs/zh_CN: add LSM/index Chinese translation
Applying: docs/zh_CN: add LSM/apparmor Chinese translation
Applying: docs/zh_CN: add LSM/index Chinese translation
Patch failed at 0003 docs/zh_CN: add LSM/index Chinese translation
error: Documentation/translations/zh_CN/admin-guide/LSM/index.rst: already exists in index
error: patch failed: Documentation/translations/zh_CN/admin-guide/index.rst:52
error: Documentation/translations/zh_CN/admin-guide/index.rst: patch does not apply
