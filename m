Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.181.97.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796218555;
	b=T1ueipDFVqOlb73AUYhe82KnTdwujV/lehT4maSZS44gulcQ+7yklnB9SP+9Q0U2hAB+
	 2Z1C4qT62yQrCYwI2PB3y+8+74bSU+I457wVC6giP2Ju46iXlL84DHcluB3We3oNb5KjO
	 2HvRi6EabjMYUfKTW1MqoNMwBm11MZg1fX5nvwpRgCLHsuooYUyJgrKRg/E7A3tqVThyp
	 /bxa/jMNTswgs3mv/iC49lr7tABLKX6JitdvctqrDjazQopvu7c5v3iPvK7jBcW/948LZ
	 bTS4EZ2++TYDs+3YiL35mRQLTQQ7594MhLo79fPjCOd8KX+LHBgCZvuIphCW5z4HydQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796218555;
	h=DMARC-Filter:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Anti-Virus-Server:
	 X-Virus-Status;
	bh=vmtB8IScvUbLwL+CiDpAmSV7Q9l4M04otrHW9c2Xpy0=;
	b=iX2qpkwjgySF6Hj+OwRnfSSiplgKIWPSmlVec4pKLVEQT4EA25fiarj82nrsPlr/oM4m
	 ydY8P2unyGx31IO+3t9Y5GWXyU7gmAXA2MsKk9WEiBndonw8PKBNAv71yccqsNnyWdYum
	 ODazfmvBpWXiki7O4vXrd0sDWe/SwiGrCd5F5gXmlven46CyT+sVVrYqynzgR2SRQY4IO
	 76n9NAfzKDWn6ztYuLO2x5pPMYz/Mi/U9CqBUtlU8YUUYuukJLQHY7vf+E5SXpxld74Yf
	 oocNmSYxbaWew9c7x1q4eZPjf55lYgcR+oYMHxL/yUi6qkMv0TBO8Foa9oZOyqMry0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=I-love.SAKURA.ne.jp;
	spf=pass smtp.mailfrom=I-love.SAKURA.ne.jp;
	arc=none smtp.remote-ip=202.181.97.72
Received: from www262.sakura.ne.jp (www262.sakura.ne.jp [202.181.97.72])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2840606A31A
	for <linux-security-module@vger.kernel.org>; Wed,  2 Dec 2026 13:35:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2840606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=I-love.SAKURA.ne.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=I-love.SAKURA.ne.jp
Received: from www262.sakura.ne.jp (localhost [127.0.0.1])
	by www262.sakura.ne.jp (8.15.2/8.15.2) with ESMTP id 6B2DZpAr087866;
	Wed, 2 Dec 2026 22:35:51 +0900 (JST)
	(envelope-from penguin-kernel@I-love.SAKURA.ne.jp)
Received: from [192.168.1.6] (M106072072000.v4.enabler.ne.jp [106.72.72.0])
	(authenticated bits=0)
	by www262.sakura.ne.jp (8.15.2/8.15.2) with ESMTPSA id 6B2DZpmD087862
	(version=TLSv1.2 cipher=AES256-GCM-SHA384 bits=256 verify=NO);
	Wed, 2 Dec 2026 22:35:51 +0900 (JST)
	(envelope-from penguin-kernel@I-love.SAKURA.ne.jp)
Message-ID: <4f0930f3-393e-487b-87b1-338d3a499753@I-love.SAKURA.ne.jp>
Date: Wed, 2 Dec 2026 22:35:48 +0900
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
Subject: Re: [PATCH -next] tomoyo: check file getattr permission in
 file_getattr()
To: Christopher Lusk <clusk@northecho.dev>
Cc: Cai Xinchen <caixinchen1@huawei.com>,
        =?UTF-8?Q?Micka=C3=ABl_Sala=C3=BCn?=
 <mic@digikod.net>,
        Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>,
        "Serge E. Hallyn" <serge@hallyn.com>,
        Christian Brauner <brauner@kernel.org>,
        Andrey Albershteyn <aalbersh@redhat.com>, shaos <shawnq1@163.com>,
        linux-security-module@vger.kernel.org,
        "miklos@szeredi.hu"
 <miklos@szeredi.hu>,
        "amir73il@gmail.com" <amir73il@gmail.com>,
        linux-unionfs@vger.kernel.org, Kentaro Takeda <takedakn@nttdata.co.jp>
References: <20261129-tomoyo-file-getattr-v1-1-b922309ea61f@northecho.dev>
 <CALgo1C9hz-qgT40vU04zDZ+F19wjVFycJqFghpsWLbA=bnQRaQ@mail.gmail.com>
Content-Language: en-US
From: Tetsuo Handa <penguin-kernel@I-love.SAKURA.ne.jp>
In-Reply-To: <CALgo1C9hz-qgT40vU04zDZ+F19wjVFycJqFghpsWLbA=bnQRaQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Anti-Virus-Server: fsav315.rs.sakura.ne.jp
X-Virus-Status: clean

Hello.

On 2026/11/30 1:32, Christopher Lusk wrote:
> Tetsuo, should TOMOYO check these internal backing-path reads? If not,
> the hook cannot tell them apart from file_getattr(2) by path, since
> both pass file == NULL, so it would need a change on the overlayfs
> side or in the hook arguments. I can send a v2 either way.

In TOMOYO, "file getattr" permission is for calling stat().
TOMOYO does not check attributes that are not in "struct stat".

Therefore, I don't think TOMOYO needs to implement path_file_getattr hook.

Regards.

