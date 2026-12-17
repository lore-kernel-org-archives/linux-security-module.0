Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.63.66.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797525244;
	b=4j5dmyDpWLZHHcmv8Vx90TXuF3hJIIqyfXkZMpSKFbx78rcjSHXRFy/CCB0rS2BSdXQj
	 JVQIuSNbZeBCWQ5x6vz6AW3TUXzYGEceSLuCKyCgE3BlHBqeonNuWgc3lQeLm2JspMIHu
	 bkz4rc98oy2drPt5sqiq4Hwa7QD6AJZzOwH8u5uIXdx625yEQgMD/3PiG492PKpOkmXbe
	 +H3JZsuYHjhoB0NaT47RdrGsumUMWCE9W/1HeltmZL/jcHM/K95wkQpuxBCYIYppXoJ3d
	 psbLLYa2KKBhnziZ3hvyqJ7AExZtj4SELVxTGrKOQ0qTJo+B99wsNOEeF2kc2GnwrNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797525244;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=v1elAM0TU8dgeT5Mr7NwM07rJaSPrCWjdmveTWmh80A=;
	b=eg99colSE0e5RgIJQ49kMu3cBY0EcnQNqeCfgbuu4hUwsmi7qUXaIJkzXJFUa37SOet8
	 TIoKEFE1+VXSOm/ltNpEGbD9i0hIwXgnmFRJyELFEumLIlcHA8hBugWh7d6jkjdAVa4Nu
	 rGixKuYVH7OvI6i1kauCN/N96cuZ4wLzSYRdQBXksFmSA7FJ2FOuEUYJ+CtdOmJp2fyD5
	 dGSjoaerIJHwMS/gRkDZ+ef1BoJiwRgMQG4oxsMmPYNXiIl84YFOOiUllX0swQBhYb1Lh
	 ZXUBNhBZu9C5YzSFZ3dhvnun+9gEYq20w0Xpqf64EVsJ0dR7qbnEGk3ya47oBkgqIMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hallyn.com;
	spf=pass smtp.mailfrom=hallyn.com;
	dkim=pass header.d=hallyn.com header.i=@hallyn.com header.a=rsa-sha256 header.s=mail header.b=GoWUHBHb;
	arc=none smtp.remote-ip=178.63.66.53
Received: from mail.hallyn.com (mail.hallyn.com [178.63.66.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5733B606A31D;
	Thu, 17 Dec 2026 16:34:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5733B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hallyn.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hallyn.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hallyn.com header.i=@hallyn.com header.a=rsa-sha256 header.s=mail header.b=GoWUHBHb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=hallyn.com; s=mail;
	t=1797525240; bh=yXS1vlyquc6aW2FfV6gttHwcSd/gUFVAzXQYqg8gu3A=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=GoWUHBHbz0Sa8G0oG40435qQDDoUtCmws6pDhuI/9gEHW9booJ9hiPOjkYwehXY9o
	 Aq2ox1d9CMQCYW2xjQeUITs0TY0+8oJ9XFEjXvisDQVvughWCP4Y25WKmxqstvH83e
	 YehO6LZc3GZRnK29pa0BBA93QTj/dnRh/ts4XnGNpAaBGBWveJNubhi8UHlddUvjms
	 jVhPQbSl4S9o2aZS6SCtU22PQgI70g5vy4DkqofECLUMSJeWzlDBr0FHO/dJpNJlGD
	 gA4Ixl6M1kYVYMsC4VeGwTV2moUFVOgRHb6W0pwbFJ9AYcsjhH6NH2jixMhY2b7SSi
	 cH19NHCo73xkg==
Received: by mail.hallyn.com (Postfix, from userid 1001)
	id 649AD69A; Thu, 17 Dec 2026 10:34:00 -0600 (CST)
Date: Thu, 17 Dec 2026 10:34:00 -0600
From: "Serge E. Hallyn" <serge@hallyn.com>
To: Josef Bacik <josef@bacik.io>
Cc: Micah Morton <mortonm@chromium.org>, Paul Moore <paul@paul-moore.com>,
	Alexander Mikhalitsyn <alex@amutable.com>,
	linux-security-module@vger.kernel.org, linux-kernel@vger.kernel.org,
	Mimi Zohar <zohar@linux.ibm.com>,
	Christian Brauner <christian@brauner.io>
Subject: Re: [PATCH] safesetid: don't print the raw value of a kuid_t
Message-ID: <ayQO+N8BCxSszTEG@hallyn.com>
References: <20261215-b4-safesetid-ids-v1-1-17f381ae737c@bacik.io>
 <ayMGEE8umU+y4T4s@hallyn.com>
 <ayMG6nruT+JAv70w@hallyn.com>
 <1797520657.2b5adf290519e3b8@bacik.io>
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <1797520657.2b5adf290519e3b8@bacik.io>

On Thu, Dec 17, 2026 at 10:27:25AM -0500, Josef Bacik wrote:
> On Wed, Dec 16, 2026 at 03:47:22PM -0600, Serge E. Hallyn wrote:
> > Actually is there an actual change in behavior here?  You are
> > always converting to a uid in the init_user_ns, which should always
> > be the same as __kuid_val().
> 
> No, it's the same today.  I should have said what it's for.
> 
> We have these helpers so that we don't have to audit all the users when we
> change something about kuid_t.  And this prepares such a change: with isolated

I see.  That sounds good, then, thanks.

Is there a mailing list or git tree where the changes for 'isolated user
namespaces' have been posted for review?  I know there have been
discussions for years about it (involving Christian Brauner and Stéphane
Graber, at least), but it's been awhile since I've heard about it.

> user namespaces a container gets all the uids for itself, and doesn't need a
> range of the host's.  kuid_t gets 64 bits for that, and the upper half says
> which user namespace the uid is from.  So __kuid_val() doesn't fit in a %u
> anymore, but from_kuid() still gives you the uid in the init_user_ns, if there
> is one.
> 
> > In fact isn't there a patchset which special cases from_kuid(ns, x)
> > to skip the map_id_up() and just return kuid_val when
> > ns == &init_user_ns?
> 
> Yeah, [1].  With 64 bits that one needs a check of the upper half, but that's
> only in from_kuid(), and not in everybody who prints a uid.
> 
> I can send a v2 with the reason in the commit message, if you want.
> 
> [1] https://lore.kernel.org/all/20261205095025.185272-1-liqiang01@kylinos.cn/
> 
> Thanks,
> 
> Josef
