Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796599334;
	b=iwjpzCNwelnuhZdbDJK0zZxRflaFAvD5jxqFNCijZ7Qf1x3/SgN97XrkxYa4P99kSrfa
	 cNX2HpWB17JQEkErZG3IXJ2HVF3wRVpAHspYy02iKW66eL++BHMvxJZ4DgHrBdS34CpSH
	 XKluQVaXG2ADMgs6KNByc4jvfqZcKdbhYW3Eoo/QPYizfTuYO/8n7aOSSN7odwE2GZYck
	 Sh5duyxpQiYczacO+2mY80dLBtVpE1wWfZ+RotogyUt72fZO4eZxmwHgLG7vwZnGgGEom
	 uvGhfSHmtR26eauFmcfjiYRG1okm+zZG4QsrwjmQfpYyITZ4omPjQdVmJn+cfAGYxjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796599334;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ln5ivbwe4YarVT9OXoLa+jzp5uBttPpfDX3MbQTyKx0=;
	b=IuQEGF4gd0mFaOkKDFFWz9VhomTJIQ1Ux17rWQ5cMx+Kr8YGhx4OI1RiB4vqzVGccQSI
	 7KHTIndSpBJCD1IxxY6mhjqQwKVOm76arJxBTdcsObFdJ0kowPbAVAiwBpcZVRRcJbOs6
	 KTdbJz5MVeofGxN41ygExO//6S/w/CLRg1ngKUffF6qjXq9aafrkOSjrvuaFwlGtKCIbW
	 UBgS7qGk1ZdMpHpycFSMWxLqUZ0Wf2UgOTV+Ffj1kvE5cu0A88sJijNmRDmv/kIReMI3k
	 lKT7CVupUG2pXET12dIpcaKIkD4zNlSY/jwv6q4nMLEjawwZsMxeXe+RgXhOEGB0gkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="EZ/kdUXW";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D112606A31F;
	Sun,  6 Dec 2026 23:22:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EZ/kdUXW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 400B51F0093B;
	Sun,  6 Dec 2026 23:22:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796599334;
	bh=ln5ivbwe4YarVT9OXoLa+jzp5uBttPpfDX3MbQTyKx0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=EZ/kdUXWx31xFaADZJ5Gwh7uGEMFO3NEJ4lCjTDemnaC+xnFnoAXjLK8QZkYBndWf
	 SBK74oR2VLT//oumEIIWqwtmflh8jSeb9clnkiTTZnCXRXxotoa9qYGolIsBsuuBFF
	 qcnsLarYbsz13EiuOzyN/XRpRhPQwna7Fx5ZVycE5/gSVEEPvI/NW+q6J9508vDnN5
	 pbCdY8nOpgvpH48wLory9HDgHXkdhitQgW9rztK2m/U1pxGWDVGue+0i0O2nNcDhAB
	 n/6XivMca7Yc2jncPvDldngyo8wHDshhOxXb1+sMgTMjqW56BmNkKVH2bHAG3dJBJy
	 9YT9ZatiJi+Gg==
Date: Mon, 7 Dec 2026 00:22:11 +0100
From: Christian Brauner <brauner@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
Subject: Re: [PATCH 3/4] landlock: serialize TSYNC without exec_update_lock
Message-ID: <20261207-allgegenwart-kuhmilch-erachten-caadde914ab1@brauner>
References: <20261206-work-landlock-tsync-v1-0-c735a72bbf27@kernel.org>
 <20261206-parolen-sensation-taschen-9b59ca9aadd5@brauner>
 <sashiko-outbox-253001@kernel.org>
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
In-Reply-To: <sashiko-outbox-253001@kernel.org>

On Sun, Dec 06, 2026 at 11:10:58PM +0000, sashiko-bot@kernel.org wrote:
> Should wait set WQ_FLAG_EXCLUSIVE in tsync_op_wait() to avoid a thundering
> herd on tsync_op_end()?

Every operation kicks the losers out with its task work anyway so this
barely matters. But the wakeups are keyed so exclusive waiters are fine.
I'll fold that in.

> Can parked waiters from one process cause O(N) spinlock-held scans in
> tsync_op_busy() and tsync_op_end() for unrelated processes sharing the same
> bucket?

Operations always sit at the head of the bucket so tsync_op_busy() can
stop at the first waiter, and tsync_op_end() only needs to wake anyone
if someone actually waited on that operation.
