Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797960505;
	b=0xGBIbdD7PIvwyo5NiGdvifYR26W3E+rohZhZ9Ogy2WufzGcy34uvApXZjZq4dgqtbhi
	 Db6E5AqXB82L58jZVAsK/pXinEecpkQBxfAyAYKE8GMhpWxblo+CIviCIrfmrgrzvyZiO
	 +8KMYVwa2/afNczzMJFQNc5J63ie++uBTm48Tu/0WPpbsC95ZCYvw6jdQAlpTVT+VsJ5j
	 t22twmpesNPOc/Tv1y0Vcj93WL9WfpZBzeGYPz5m4yKnhsQbDJb4PbcH540cu5/FNeV3d
	 BbsdagN9Sf/v/YpH/nZzegBsU3p7M1Mh1h+xKXn9Sfr2DkoomQxC/0XWrQyQxVB+K8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797960505;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=dZR3G3w+MNTb6IqhB22O2lhgHErcxWIxlDa1AWBX27E=;
	b=VgryraBy5KNET5842SasEnELI/Ho+EMuUfOT5FsvVBTSe5XP6OucPTnWmgzl8CgxUh7O
	 ksJKb5GHzCga2K7vA77QpFWbJPpKjqV2RuFDr8eUnOykQCSrtbNV1yq0N1yTBKv0RMjez
	 BccqMDfGMVzJRrBLorJWdsoqWxo4OZ0L2NP8ExNM+L7biApCItTI+frq3i+fbyPMO2oKo
	 Pyop8i/NxVQaLRVYy+4G/P4yOoEAS15TxP1dtPkbV/LwZbO15nOuju89LuXUMLKzkCOI0
	 aT3YztcACtQhpv+x68eXgCVT4qObGZtzrsIZnnhrX51F0kZWq6M6hdP1QUa6qhUeG4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gWKUwi3C;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B73E6606A33B
	for <linux-security-module@vger.kernel.org>; Tue, 22 Dec 2026 17:28:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B73E6606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gWKUwi3C
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bdbf05de88so8024975e9.2
        for <linux-security-module@vger.kernel.org>; Tue, 22 Dec 2026 09:28:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797960503; x=1798565303; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dZR3G3w+MNTb6IqhB22O2lhgHErcxWIxlDa1AWBX27E=;
        b=gWKUwi3CAUypvQWzvyMJ97tan3UNUcIBr5FU4IhcFndKJue/gwvxRtzs/j1km1XA43
         y7UcKsIuYSXEbvwQinZTS2aC2sgzSEzEP/EvaSHd1nkDwcVES4cV5Iv+b/54zEM8Jr7o
         wBGyI1rvzyyjGZKiY6TA+IHNIEEhAESaYi5cJW9xTbLLZsQea2uB/fA6fCiT660QI0zF
         VDjUnn7ftyGiANi46dWz3yrvB4fspdR1YTZy44BguQAJCkGsYOUz9CD88Gp9WxiRDQfv
         JTzOmg4SQWxguSobC5IEskagN1ZBXEZxOb2vvU5BIghPTQYIRddDVKCW8Y+9KHI2oCkO
         ZiQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797960503; x=1798565303;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=dZR3G3w+MNTb6IqhB22O2lhgHErcxWIxlDa1AWBX27E=;
        b=VY5pVmqtPTo5NqvxED47lZwFsvaF/rIypRE9Gekn9Ve4/ZLUMQEUXr7xu31cftoO3G
         37d8lFV4P0RO5cnMAEBo4d3yzpyq98E2Wh6egSOQiT/osUxoo/l5a+SBnvTWWcG4wDWY
         oU7rgExeVrCKd8Zckg8L34UCMnVe5TShKPrd7HLHYB5MDn0wTNLZpfb/Fp0WBMCEkLnQ
         HELL8aUaBnQuViTE7en108kVLz6/uOczXKY/jYG4jegQwnmsIsUmEL2CRmaY8jXlgsQ9
         RiSQ8O7JszTTFkMpKc3s3Q26mK8CXS0bMiuitQTmsD32kGV8a7VRBg3JX7aQQ4gsy1O8
         tgag==
X-Forwarded-Encrypted: i=1; AL+hErEm+Qup8dJzkhNJwsEQu9G65LDBha0jJjRGMRxQU3SLuj1I03bwgtjJS72XPRbjAUKidxyVayhvwl3un8ntcs2LHS1Fzik=@vger.kernel.org
X-Gm-Message-State: AB4q+uFzzmGp8GQfabWaQAeqcL4KC82AeJ1JkQs/j4AR1zn9gdItu+x9
	HXPVTPRNDGOq17CH9dPWlmAiTt9e4KuEPiTk0GYyDvK5M7M+wA1pf6oB
X-Gm-Gg: AZFdTZdkmtcIcFK4uAzEI+erhXGWHN6b6QQ0HBKu999jIh0uweC9hsaJTqN9SpPhKi5
	b5HrvtRFXDz8fAnha31dd6AE7B4GEJs33Hmzo1GIWt7slU8EHGzbYGJ0djD6K9ABnkr48QAkPu+
	7c8HZ6xq/Ev1fZ+YNn3m+1pqvdun4/ho3iwGctqe7YCk+PYFJYkggKXmmJInXYS9LUOhRacXKBI
	EEF0ZVpvw4H6dowjF/cteQkjSVAgr/zTBgV0QxtvcqrjNs/1B+Xex2p9HfU1UuAwKymYdtu5dH/
	OnnYUXfPI4ovfMayMqC33BTGEo4rEveCRCEwHhTDyNX0MsrHFCEdy8wa5guKTkmk/KojRDxyzC7
	ddE2D8AGyPRImoj4HFXQgG+Vw7L1itNc1WLYVkFUZoyjqKBWrgTVzjvZyO2wyhx8DGF6MbAlZUS
	AWh3AjPqNTbZupRn31iCxCuPyxWodFm5qCE20Cv8QQSTFPEkcNBuE+wZ/ZXNjvq6E9niM7fNGyL
	wvP1NwMtx6+FJbDlu2xeVWvwn6DWPk562BwcHEKfghfPPH9vCGQHtNO0YKIQ1zHbnXqunIRPo5h
	hGs3wtCpBdZ2YC2NLnt1WLNIgjmFrJPNEkjvxcM0bxem2K6je2ei5DmjgjcZuKgq7T3TOhQ/jYm
	0
X-Received: by 2002:a05:600c:6610:b0:4bd:c1d2:ef1c with SMTP id 5b1f17b1804b1-4bdcf8c0573mr48079935e9.32.1797960503051;
        Tue, 22 Dec 2026 09:28:23 -0800 (PST)
Received: from localhost (ip87-106-108-193.pbiaas.com. [87.106.108.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e934bsm302942475e9.3.2026.12.22.09.28.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 09:28:22 -0800 (PST)
Date: Tue, 22 Dec 2026 18:28:21 +0100
From: =?iso-8859-1?Q?G=FCnther?= Noack <gnoack3000@gmail.com>
To: =?iso-8859-1?Q?Micka=EBl_Sala=FCn?= <mic@digikod.net>
Cc: =?iso-8859-1?Q?G=FCnther?= Noack <gnoack@google.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-security-module@vger.kernel.org,
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 27/27] selftests/landlock: Use EXPECT for checks that
 later steps do not need
Message-ID: <20261222.e3009204bd4e@gnoack.org>
References: <20261104-selftests-refactor-v2-0-c52f23f7ce33@gmail.com>
 <20261104-selftests-refactor-v2-27-c52f23f7ce33@gmail.com>
 <20261204.eeMug8mohJah@digikod.net>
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
In-Reply-To: <20261204.eeMug8mohJah@digikod.net>

On Fri, Dec 04, 2026 at 06:08:21PM +0100, Mickaël Salaün wrote:
> On Wed, Nov 04, 2026 at 10:09:13PM +0100, Günther Noack wrote:
> > @@ -7047,13 +7047,13 @@ TEST_F_FORK(layout2_overlay, same_content_different_file)
> >  	 * through the merge point is still allowed.
> >  	 */
> >  	for_each_path(merge_base_files, path_entry, i) {
> > -		ASSERT_EQ(0, test_open(path_entry, O_RDWR));
> > +		EXPECT_EQ(0, test_open(path_entry, O_RDWR));
> >  	}
> >  	for_each_path(merge_base_directories, path_entry, i) {
> > -		ASSERT_EQ(0, test_open(path_entry, O_RDONLY | O_DIRECTORY));
> > +		EXPECT_EQ(0, test_open(path_entry, O_RDONLY | O_DIRECTORY));
> >  	}
> >  	for_each_path(merge_sub_files, path_entry, i) {
> > -		ASSERT_EQ(0, test_open(path_entry, O_RDWR));
> > +		EXPECT_EQ(0, test_open(path_entry, O_RDWR));
> 
> Could you leave the first two O_RDWR loops as ASSERTs? Those opens copy
> up lower files, and the next phase needs the files in the upper layer.
> 
> In test_layering_does_not_break_refer(), the second rename moves the file
> back. It should only run if the first rename succeeded.
> 
> This should be justified in comments (same as for my other reviews).

Done.

–Günther
