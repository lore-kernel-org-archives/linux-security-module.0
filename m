Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.157.188.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797780175;
	b=ub3pVZwsPWH064FzUjG/DScxZCiev+mv6UWQlSYuo2t69u/AJ20fnDlRLVcVxoOFijeO
	 DQXINE9d8MtXcJZk2tdqxlXyoG7nIi9PXdegF/P9u1noTbKW9cG3SXC0orrCTwm6Wo+VD
	 Wmf4y0zaGfQXZoGu44LZxNeeS5lv4UQkdImIS4EHwBaSOKH3/LVyq0I3mdm0dOomEUKWo
	 43uYXdlMbYX/yvvc9KR75cwytfFRVE9k2pOvxC8verUSl3RGvjVFiyVv4DQ/5EcR5yl7U
	 9jzobMGeOfWrMVIIEloEm5JYzGxkTpAH1Rsoe2zhd8F0Iz2CwbzWjPny+XWIaTUt5Rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797780175;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Infomaniak-Routing;
	bh=hOG9vsjrSh7H1l/oKPXQ4CGWJ4AjNOszq2JjcakTK5M=;
	b=n7ptlakCbmoKsX9furYt3w/NHw3fmp7psCdHYvoB9tZ2AID65uNdLVQi/lYll0Dt7kwm
	 i2HtfxChVzHHgqDRSyjdJQdzJ5qL7nxrMLK+A9I/f/f3SPmOtPsqFUAa+wotOiqfokP6F
	 bOHYrtfHtmbyOJprP8e7ZJ/ptrbnzIr0P7OURolf8Y2NNH7iCyEMI7T1XjdHwIhiEe6zF
	 NY1G6zrP1Z/cAYPiJBfiF0cVU0nrXv+eenqRR6L4HgrClbLeWxdBU+4gmUGicSB+zxdJn
	 5+rS/N6XAiBHPHBwFGAs3G8IL597cPO7JGdcTQbNxhaxLv2q4DWfEUUU029rT5tKLPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=digikod.net;
	spf=pass smtp.mailfrom=digikod.net;
	dkim=pass header.d=digikod.net header.i=@digikod.net header.a=rsa-sha256 header.s=20191114 header.b=rZMY0JbG;
	arc=none smtp.remote-ip=45.157.188.8
Received: from smtp-bc08.mail.infomaniak.ch (smtp-bc08.mail.infomaniak.ch [45.157.188.8])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ED6A606A685
	for <linux-security-module@vger.kernel.org>; Sun, 20 Dec 2026 15:22:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9ED6A606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=digikod.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=digikod.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=digikod.net header.i=@digikod.net header.a=rsa-sha256 header.s=20191114 header.b=rZMY0JbG
Received: from smtp-4-0000.mail.infomaniak.ch (unknown [IPv6:2001:1600:7:10::a6b])
	by smtp-3-3000.mail.infomaniak.ch (Postfix) with ESMTPS id 4jslWT4XZGz2RRs;
	Sun, 20 Dec 2026 16:22:45 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=digikod.net;
	s=20191114; t=1797780165;
	bh=hOG9vsjrSh7H1l/oKPXQ4CGWJ4AjNOszq2JjcakTK5M=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=rZMY0JbGWDG37xYFyIGUtMc4rJezy3R2yFEG25ajB6zWkHTe7tKG05Yqxw+5fxAvM
	 mGpzlX4pGyVDwQUaUx//E8/cgrPaYELVwd3vuH8RkMXjbY4LlDQCkY90DTomOlHh3j
	 63CpL9vT454C0sJZcbtQjZTuEfuMVOJNBKI1qSqc=
Received: from unknown by smtp-4-0000.mail.infomaniak.ch (Postfix) with ESMTPA id 4jslWS6DZJzDvK;
	Sun, 20 Dec 2026 16:22:44 +0100 (CET)
Date: Sun, 20 Dec 2026 16:22:44 +0100
From: =?utf-8?Q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>
To: Mallika Suri <mallikasuri10@gmail.com>
Cc: gnoack@google.com, linux-security-module@vger.kernel.org, 
	areber@redhat.com, Andrei Vagin <avagin@gmail.com>
Subject: Re: Landlock and checkpoint/restore (CRIU)
Message-ID: <20261220.uaVee3ohr1Ed@digikod.net>
References: <CA+1-q-wDDCokh800X=+oELBeWT52D2coNA8M62K25Hi7W=U1Dg@mail.gmail.com>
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
In-Reply-To: <CA+1-q-wDDCokh800X=+oELBeWT52D2coNA8M62K25Hi7W=U1Dg@mail.gmail.com>
X-Infomaniak-Routing: alpha

See https://lore.kernel.org/r/20261220.ibonahj8Aeth@digikod.net

On Tue, Dec 15, 2026 at 11:57:26AM +0530, Mallika Suri wrote:
> Resending as plain text, the list rejected the HTML version.
> Sorry for the duplicate.
> 
> Hi Mickaël, Günther,
> 
> A process sandboxed with Landlock loses its sandbox after CRIU
> checkpoint/restore, silently:
> https://github.com/checkpoint-restore/criu/issues/3415
> 
> CRIU can't even tell a task is landlocked, so it can't refuse to dump
> it. Would you be open to exposing that, say a line in
> /proc/<pid>/status or a PIDFD_GET_INFO flag?
> Or is there a way I've missed?
> 
> Longer term, would reading a domain back (layers, access rights,
> rules), maybe behind CAP_CHECKPOINT_RESTORE, ever be acceptable?
> I'd be happy to work on either.
> 
> Thanks,
> Mallika
> 
