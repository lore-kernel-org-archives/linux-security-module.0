Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.181.97.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797257802;
	b=UNCo8hd1r2YsZkgCDI9RCv0r+aS0grqq31pDChogIRisANR32MLOSg4gmGp110TnvPjU
	 IsIaf9PFN4EsJKrDJ5lLKmlHpzDYOYstGP9k9Tx2fzB9o/m7pkk+oiB+ufAl0P/HII+xo
	 4omAzubaIuVxpCz6Hw1l4d+qxgL2BVZXB40d7pFe5QAdQIadZfrjvG45Fnu7FIg0yaw+n
	 lN5xCke33Im655IXkWfuIj9O6ko3mwINOY30p1Um2WeaVDbGb/ayqs7Dgb4SXviVXwMjA
	 mSsSh3i6Mf6xQzXqhsvdAFhx8nnCqvH40mYVLACS7fjPf1BR5BcEjFpXLgouqBYLr4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797257802;
	h=DMARC-Filter:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Virus-Status:
	 X-Anti-Virus-Server;
	bh=ZBD1VSJ9/qMTj4SyzjJpXjGGrt1hpcjZlqfe9NiXcbU=;
	b=OkV2zHgePWavtNKJOJ/5B2PSFudL68CS27kEHzSnCDA22s9+SXX5H6qDC/1dvmjxKRh/
	 1m8GyfqzPs8QRqon3To6M0aNL+ZlVqT5Re3fmEpJTzvqwL4Q0fBvpXWiPLk7m0sX+N+h3
	 Tq8BgIe4++eywTrBqm+O3iJGfG7ue7QgFmxmGSR4Yo98+uMoArSGTmyTbgwTJ0zphekK5
	 HmHoqqA/2m6d9zhHqX6mQ9y8dEUmP5QWqpnwGq3g+Yi7KK3N2EnMtaM10msRBwe8kHq9A
	 5r4s7x6bfub7vOTQDkjMSA68sG/viXhrEY/G1l6kB4wiG47hccpZnEi2rTuAwAh9BUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=I-love.SAKURA.ne.jp;
	spf=pass smtp.mailfrom=I-love.SAKURA.ne.jp;
	arc=none smtp.remote-ip=202.181.97.72
Received: from www262.sakura.ne.jp (www262.sakura.ne.jp [202.181.97.72])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CA14606A32D;
	Mon, 14 Dec 2026 14:16:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CA14606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=I-love.SAKURA.ne.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=I-love.SAKURA.ne.jp
Received: from www262.sakura.ne.jp (localhost [127.0.0.1])
	by www262.sakura.ne.jp (8.15.2/8.15.2) with ESMTP id 6BEEGIqm048639;
	Mon, 14 Dec 2026 23:16:18 +0900 (JST)
	(envelope-from penguin-kernel@I-love.SAKURA.ne.jp)
Received: from [192.168.1.6] (M106072072000.v4.enabler.ne.jp [106.72.72.0])
	(authenticated bits=0)
	by www262.sakura.ne.jp (8.15.2/8.15.2) with ESMTPSA id 6BEEGHRU048633
	(version=TLSv1.2 cipher=AES256-GCM-SHA384 bits=256 verify=NO);
	Mon, 14 Dec 2026 23:16:18 +0900 (JST)
	(envelope-from penguin-kernel@I-love.SAKURA.ne.jp)
Message-ID: <7b3a28aa-ea62-4006-b766-af668ed5e370@I-love.SAKURA.ne.jp>
Date: Mon, 14 Dec 2026 23:16:13 +0900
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
Subject: Re: [PATCH] tomoyo: Use isdigit() in tomoyo_numscan()
To: Paul Moore <paul@paul-moore.com>, Thorsten Blum <blum@kernel.org>
Cc: Kentaro Takeda <takedakn@nttdata.co.jp>, James Morris
 <jmorris@namei.org>,
        "Serge E. Hallyn" <serge@hallyn.com>,
        linux-security-module@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261014165532.329933-2-blum@kernel.org>
 <CAHC9VhR8=-yiV5p93sDvmnQZK3QmnDdmZS+J12muxx7VXPq5+g@mail.gmail.com>
Content-Language: en-US
From: Tetsuo Handa <penguin-kernel@I-love.SAKURA.ne.jp>
In-Reply-To: <CAHC9VhR8=-yiV5p93sDvmnQZK3QmnDdmZS+J12muxx7VXPq5+g@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Virus-Status: clean
X-Anti-Virus-Server: fsav413.rs.sakura.ne.jp

On 2026/11/05 5:58, Paul Moore wrote:
> On Wed, Oct 14, 2026 at 12:55 PM Thorsten Blum <blum@kernel.org> wrote:
>>
>> Use isdigit() to replace the open-coded implementation.
>>
>> Signed-off-by: Thorsten Blum <blum@kernel.org>
>> ---
>>  security/tomoyo/common.c | 3 ++-
>>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> Reviewed-by: Paul Moore <paul@paul-moore.com>
> 

Applied. Thank you.
https://sourceforge.net/p/tomoyo/tomoyo.git/ci/0cf16e69e937a181b84bdce0dfe4e0b73db45308/

