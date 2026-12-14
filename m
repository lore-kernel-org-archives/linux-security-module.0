Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.181.97.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797257800;
	b=BBav2MWjw4bCJrElPcEE/PCS/HKyl8MydemS+lqPaTMHNoo98Ns4tgj49yihFddnx5Oc
	 VeVpoaEBmwo+zD+ZpW5/F4tbO0U9dPQpOOyONnVjhGoAF9hClPPg+eZTwWVOpxidU1M0N
	 adaysh5T/VGSGCgrISFKKFT9WwTP3rL5cbhbQ6+8W88RDMAWWUxv0ahsO4z8jv7tn3ODK
	 UtXz/5du6gwWliQNyjrbgX17YqvNYKGUOnuwIdCBY1ptXLcjLkAi6DyQRPIIe1aOCZ4rB
	 qoRvrcN28QkolyTdLfAbqiXm+5wnOfJAzMV/ss0zsJfroQde0TUsXUOpzSk4zC/msRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797257800;
	h=DMARC-Filter:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Anti-Virus-Server:
	 X-Virus-Status;
	bh=XQXqiESpvXTK10f5uaWk5GLdn3oAzfnYCjRopUUlMyg=;
	b=rzwHkKYxQ9C6VNlsOBk69XrLlRQK5bUb/Bk/gp6/zM0msqtJhHQYZZxlqeBZOcN/u/IE
	 nKFCFD81aT2hqCRPSpfjomA4D/Tzp7SFa3wBzRkMtzWwRBGzeL4OvtF2bE8rQJNsivFM2
	 Isb9U3mQ9Y21xXU5WoxGDW9NgFw+gAUdB/6xaymdOKJv6uxzJnBCJG7+zoKge3n0JvLS4
	 pqOIamsvco5Y2TVi1IvEmAtNiOTHyNWLncA2EcS9lYPc/BTejGYEAAtUBlT7PnuUSEag0
	 MNNobZU5YeiKdf2Wr2BFEOgXPPGZdMHXc6lULlZ6aJ1SeSQItZL3vt6HEW+MTcdyzfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=I-love.SAKURA.ne.jp;
	spf=pass smtp.mailfrom=I-love.SAKURA.ne.jp;
	arc=none smtp.remote-ip=202.181.97.72
Received: from www262.sakura.ne.jp (www262.sakura.ne.jp [202.181.97.72])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7238A606A31D;
	Mon, 14 Dec 2026 14:16:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7238A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=I-love.SAKURA.ne.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=I-love.SAKURA.ne.jp
Received: from www262.sakura.ne.jp (localhost [127.0.0.1])
	by www262.sakura.ne.jp (8.15.2/8.15.2) with ESMTP id 6BEEGLvW048660;
	Mon, 14 Dec 2026 23:16:21 +0900 (JST)
	(envelope-from penguin-kernel@I-love.SAKURA.ne.jp)
Received: from [192.168.1.6] (M106072072000.v4.enabler.ne.jp [106.72.72.0])
	(authenticated bits=0)
	by www262.sakura.ne.jp (8.15.2/8.15.2) with ESMTPSA id 6BEEGHRV048633
	(version=TLSv1.2 cipher=AES256-GCM-SHA384 bits=256 verify=NO);
	Mon, 14 Dec 2026 23:16:21 +0900 (JST)
	(envelope-from penguin-kernel@I-love.SAKURA.ne.jp)
Message-ID: <d2ce4d43-0b8a-4df8-80f3-388d62149673@I-love.SAKURA.ne.jp>
Date: Mon, 14 Dec 2026 23:16:17 +0900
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
Subject: Re: [PATCH] tomoyo: Drop FOLL_FORCE from tomoyo_dump_page()
To: Chris Down <chris@chrisdown.name>, Kentaro Takeda <takedakn@nttdata.co.jp>
Cc: Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>,
        "Serge E. Hallyn" <serge@hallyn.com>,
        linux-security-module@vger.kernel.org, linux-kernel@vger.kernel.org
References: <3c1a731469fb589685dd2168f7c8def736d806cf.1795863061.git.chris@chrisdown.name>
Content-Language: en-US
From: Tetsuo Handa <penguin-kernel@I-love.SAKURA.ne.jp>
In-Reply-To: <3c1a731469fb589685dd2168f7c8def736d806cf.1795863061.git.chris@chrisdown.name>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Anti-Virus-Server: fsav113.rs.sakura.ne.jp
X-Virus-Status: clean

On 2026/11/29 3:04, Chris Down wrote:
>  security/tomoyo/domain.c | 3 +--
>  1 file changed, 1 insertion(+), 2 deletions(-)
Applied. Thank you.
https://sourceforge.net/p/tomoyo/tomoyo.git/ci/cde3229c62e53217d0623f0332513898831d1411/
