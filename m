Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798660925;
	b=Jv61sRHFMMHpAs+eZI3DZFwCEHCmH0B8wbUuI4WpZv9FpTwzVPCCPel89uw0mEvucsUK
	 LfJ+aqOXPwlIyBv1NpYmHA9ZnawApmP0w6sZYvwkW+06nwYidkMR48wQjlJeW7m/Ay3CP
	 VzC2PSMXmBnjeQ9FDQWbsmGm8VddMZrtNGksjCdMGmgzMvwBiVKU6IzrVyQKSLwie7aXy
	 AFgAwc00h1CqmXMbbauTUyTl9mrrHbC9pXPhXW4zO3htorjzvkkLlQ2NT4BsoQzvliAA5
	 hhxrCc1pwXwWl+2huKPyeU2r87BasEfIF4VOzZfMKlQxdweAEswrxN9aIrSwWHqfqEw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798660925;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=QSrrQBv3WXVGjzMzG9+bW+YdccAvcXSlcSJaXtLsX74=;
	b=SplvVi4GAbzZENeReov3zo7RoVCVOQWmvzsTlmi0PkR8ZTKP3jR/6FQXpjsiCm6burnx
	 CXUQcaXYVpqJAHXsZNkyRfhDF1FdJGbZYf/heuxCAjYqFo7vmsGOgKgcZw9XsQmDQXIil
	 ATDiMz64nQxqiARmB1cIU8fhk+d367moqsAWXBTdf4qc2hqC0+5SFQcOVndXv7qu5J0T/
	 rlydLN/9iQYAMzQyWphHXujQqbVaGVM8Q5ywvo/RlrYBysYmw7tNERQZDasBPhSKM6FjX
	 Kp9VbFvw8CIrTlwdqvprbB5lBRzRBTuPJD5ojsOrIDqO7n4wx0mKErW56PIAh70UKXw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iL235BvF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.178
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12C3F606A684
	for <linux-security-module@vger.kernel.org>; Wed, 30 Dec 2026 20:02:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12C3F606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iL235BvF
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b90fc39805so71783527b3.1
        for <linux-security-module@vger.kernel.org>; Wed, 30 Dec 2026 12:02:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798660924; cv=none;
        d=google.com; s=arc-20260327;
        b=O1/muSJcbCjUUKnt+DSVxzTntE9AEIT3k0DmWBTBMOOYsHKByO5+FBBmDgT0lMG+UB
         iyd5FU3oV7So8Wn2eMfuRVurkqQG66IlEHr/6RLfqRtooa3RMpmEJLhWJUATJOE63qNw
         ALiL0jGQmr0KGl+81JVm7RLXR7anahcFxtzzTOor+4jtuF+mQNYBftUSaZmkrI9Lo3G4
         xJ2hodxuNPDL9tg3Y/1LxYEJzZ0Ltg75c+aj/HJbJjailK0ZKOAzE33BobXljeaXCQOt
         A4CuoYKo+aRlPMhDlfDUlvS2rJfBERbf4hCyIn6EMVgptBeRvMlYtx7ukYW/LO/NOHOS
         opbQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=QSrrQBv3WXVGjzMzG9+bW+YdccAvcXSlcSJaXtLsX74=;
        fh=K/dxfFr19/nESi+96cspA1lQITvcXHoeTq2Ft0byYCM=;
        b=GI5y2qTjAmc6/A+ndY/DSVLHXiJEWYZmMw2ff60jT0DdtAzlpM/bZPo2Irl8wNqi8w
         aMSGwLXjb9JjxZQgtoN7fyG4WCbeX61B13PcA3kC+BQTLZurN5zefuNNFpM0mLSAuomA
         m8C1CU3p52KiSkSU7o/odL5ueqAqPLJtdwN49gmyWD6WWJrnNezIX2DQ3eD6gVtImNLu
         vEaBfVQKKm7EdjBjLDe3o21N8kl4vu7l/F8BpKCvDcCkwGGoeCHzBztHaThafJRjkJXa
         zOMfYwN/ry42dDTEzomilgBoF+1IiNg97DlkFGwZMnmVwh/33tUPLlH8lJaUrVrW/LwW
         QzLg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798660924; x=1799265724; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QSrrQBv3WXVGjzMzG9+bW+YdccAvcXSlcSJaXtLsX74=;
        b=iL235BvFdnQWDQBEleAq01vDCmsoQyqkx1CeKzbhm3RI7DKB6muTxBEDQTLgof+UuR
         EBNIC2raPn5D7Qmd4bo3i6dE2XFIU9Y6FBrkMUNKn8NOnDJo1DjM7b6xSdPAvmYJQS15
         2PRKEZAmAA/4m4Mr0aekuanfTLD/NNfzdqr+gMs2UnFazDZ5r4qih2sa+/YDdCvs84lg
         G/6OzV3QrUg+PdRJkjxV5OeuKrXs9IUYriXgxesIAv90c6rzU425n97oaGs3Hd21Lq+E
         /iIhbcxD/Jy9DrmSPEvH5ehSBco97Ou+9DeO70X7OQVzh4inx2CAcdU1DwUSc6r3VUn4
         jpXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798660924; x=1799265724;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=QSrrQBv3WXVGjzMzG9+bW+YdccAvcXSlcSJaXtLsX74=;
        b=Iokaks2n2TnjboVkUEKQkdsv4lhPgh5MXasWYACpRchz7I3o/hzhDJnz4k4r0yilkF
         7N0E74V7kZ6s9+HR5KUbUKdw/pee+H9NfKR1wpzqNhZbkeX+L39ZFn4omJgBo1OXG71V
         C5DQwCOZgrYFJNBfOw9bMJz104hMk0E4+M/aXfu+xNiVJONEiE4itixvlrhZLQjz+SHT
         Ivf52pY0s/kP2Pzj9UV1id0DaGMVNZaeFZ8ssFyyDoDCJBl51dJXySBhP8Evd5ylrEJ9
         uREVa5dsQwdgMcSUOQOB6t2lyhyHOru5vvk40KqgKpn7UJeodr7J6a6WBwrL+wJm/hUj
         8AAQ==
X-Forwarded-Encrypted: i=1; AL+hErHrgk3LYyL2OhdEwDbTWm3KAh7mjESxg/fs9rjNhBCwlm7ZL6jXyduBDfNCxV1aoRP4rDT9o8cKHTwxJNaCVu9EUEeaRkg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFZ+z6ZOg7pKvHlq3F0pXT7+a6oIH7vlJ/KoGodb9g653u1PYej
	h8NLoyg0yAui5+4jNkiIteQAZbWTdyp5761UKotU6MjU4b+hPa4717dMEGED6/lWcuSa08ngKdj
	hZfuI5FP7n9Oo46aujbwr5L2vuFMiJTc=
X-Gm-Gg: AZFdTZc5EvyBRZHeCr7orzREqtR9TM0ozPzlwC1/cG98eZGp9RpU3o75lFjwaNQm4Cs
	PO9VM7119dRWGfVaprf68qHHYZQu/GteUMrA9PznvHZd7tti6bFTPWqQJvQ2TcQrp3JzTrem7db
	SPPTyrW4pL66ctHzlkynSV4Yv8rgMz7m58zjkIQOn4MFjNzTeu22WLvNZDXiRQhcax4KoPnJHRN
	YP1mNSKB+fpUwABOCpQw5wwDhXZBMtEaHTcCyH577TwYSW7FpBZ6hmUpagPJrgbCJZ60wWusxg+
	M3aO9mDSlZTWnTYqWWaj9iP/bTpYOcn45CpzobfWNddfKsVYrnSb3lJogoEMuF9LQ2xYV+L5CKk
	6ZJzXKfiCc6g52NI9E9YNcoS/mReGEZiNBb3rj9WyjXflIuDOLK3gMxfEszJYSq7dS9Izq3uWQW
	d/IUBw3Dr1YzRYP4w75/oQfiDZDwmnke/lJvpTS0x7yQ==
X-Received: by 2002:a05:690e:4812:b0:680:57a8:2f04 with SMTP id
 956f58d0204a3-6820e9c59bbmr5957561d50.1.1798660923799; Wed, 30 Dec 2026
 12:02:03 -0800 (PST)
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261229163222.2650404-1-ronniesahlberg@gmail.com> <4fe6854c-46eb-4f9d-8eb3-2a8e0e0032b1@app.fastmail.com>
In-Reply-To: <4fe6854c-46eb-4f9d-8eb3-2a8e0e0032b1@app.fastmail.com>
From: ronnie sahlberg <ronniesahlberg@gmail.com>
Date: Thu, 31 Dec 2026 06:01:51 +1000
X-Gm-Features: Aa3M54qGW9fZnparoG7ry9Y61QZIo0xNLidK82ektsmCKi8r39InhiomvMMjWuc
Message-ID: <CAN05THS5SV0PKfqgEq4VTnmzp_QfiP9r_PuK_XCJT_va=qGkiQ@mail.gmail.com>
Subject: Re: [PATCH 00/14] Full Mode Labeled NFS with RPCSEC_GSSv3
To: Chuck Lever <cel@kernel.org>
Cc: linux-nfs@vger.kernel.org, Jeff Layton <jlayton@kernel.org>, 
	Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>, Paul Moore <paul@paul-moore.com>, 
	selinux@vger.kernel.org, linux-security-module@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Thu, 31 Dec 2026 at 00:14, Chuck Lever <cel@kernel.org> wrote:
>
>
>
> On Tue, Dec 29, 2026, at 11:32 AM, Ronnie Sahlberg wrote:
> > With Labeled NFS (RFC 7862), a client can store and fetch the security
> > labels of files, but the server does not know the label of the process
> > making a request. Only the clients enforce the MAC policy.
> >
> > This series adds the "Full Mode" of RFC 7204: the client asserts the
> > label of the calling process with RPCSEC_GSSv3 (RFC 7861), and nfsd acts
> > as that subject, so that the server's own policy is enforced as well.
> >
> >  - 1-8 are the server side: label assertions, acting as the asserted
> >    subject, and multi-principal authentication, with which a label is
> >    only believed if a trusted host vouches for it.
> >  - 9-12 are the client side, with a new mount option, gss3label=.
> >  - 13-14 are documentation.
> >
> > No labels are used by default: the server refuses labels unless
> > gss3_label_policy is set, and the client asserts none without the mount
> > option. The server only accepts labels with SELinux.
> >
> > The client and the server can be merged separately. They are posted
> > together because neither can be tested in-tree without the other.
> >
> > The client needs support for version 3 contexts in rpc.gssd and libtirpc,
> > posted separately.
>
> Hi Ronnie!
>
> The server work is intriguing. It can proceed with review and merge
> once the NFS client maintainers commit to their side, because as you
> noted, this work becomes meaningful only when there is at least one
> client and one server implementation.
>
> A set of new pynfs tests would be useful too and might count at least
> partially as a client implementation, for the purpose of having the
> ability to test the server.

Will add that to pynfs.

I should also mention that libnfs has support for labels and
multi-principal authentication.
I have used libnfs in manual testing against knfsd in this series.
With pynfs client support that will make two implementations to test knfsd with.

Finally, I added support a while ago for this to wireshark.  To not
spam the list
I can share network captures and keytabs for decryption in wireshark
with interested
parties off-list.

ronnie

>
>
> > Known limits:
> >  - NFSv3 works, but has no file labels.
> >  - pNFS and LOCALIO are not used on mounts with gss3label.
> >  - Not tested: NFSv4 migration, and refusing labels with Smack.
> >
> > Tested between two VMs with SELinux on both, NFSv3 and NFSv4.2, on normal
> > kernels and earlier versions with KASAN, lockdep and kmemleak.
> >
> > AI was used to prepare this series, test and review. Claude Opus 5.6.
> >
> > A follow-up series will add RPCSEC_GSSv3 structured privileges and use
> > them for server-to-server copy.
>
>
> --
> Chuck Lever
