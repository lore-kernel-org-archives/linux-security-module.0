Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797898152;
	b=C44mn+mEOKNqsm6BZ6X7OBooDPHlwe7ydb2BR6fQ3u0WBrq9pSrneRk29iLD8ObA5kLM
	 jboM5CrnR6el3BeU3TWY76c4nXvqgKzXT/OTK7SWvL4n5O07VaGCzuYvIqiT2wZmVQSIP
	 bNJrJuR1gNtisqdUefspcMsZ2qh/BokM4qWlSnk8I16ltwF5WlFYLvMvL/CRNVhsmKe8V
	 I0vD/6xafRVoHaB8cu8ZjolEcQlgyBYj+p4QxWKsJCCiA+5KzJfGwMn0TES0uc1scVzIH
	 9FKMjZdOSPdTQGvGvqogvGPMdsG2bHhdXNn47A9e0Wj/1K3Qu2cbhQpVBVOHks5+Cbg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797898152;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=nhv/iDT84BBbnRm7vLsRkz2/hFUSIIT6668TUBgavWk=;
	b=llHuX2P5AkktwUlCwXpe5e3KDX6uj1u7vna0ZKIjciK7GgYjS7VQZ0Uisk83/lMhGLa4
	 BkLSx8ArqiOrpPi3f6tBvpxEWj1XzHQn6npVLisQ4S4r6pYEpf6LX+yDO/OCTqoghikKz
	 t52kMIroHIQpAqCaga5qqhqiMM4nxxVSep3ujpRhGt/qw5X5td+pCxzf0k/5ZW/IvC6Nt
	 bTQnidzLBBUVOsW54YmhnLe3pVAtZq++RXEYvM10fDtmDnYmNlgkgBS6sZeV2Yfi4ZW9o
	 pN/v57elCRYBNkqiZgUwkqWgAGP6grjkyO/o2oWspMS3bTPdwVyg3Z5pB+b79I2ukPA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=fSky3aNZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6627E606A334
	for <linux-security-module@vger.kernel.org>; Tue, 22 Dec 2026 00:09:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6627E606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=fSky3aNZ
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f5a104417eso2127225ad.0
        for <linux-security-module@vger.kernel.org>; Mon, 21 Dec 2026 16:09:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797898151; cv=none;
        d=google.com; s=arc-20260327;
        b=cVZ4izo1xAiKBuve6zjMIuwyDyYd1dEdPIDi8GfFkoe9OUi/QgAmmW0pzTHhEabyn0
         tdKjFbF7dVC6jVX/tpfqyCJpc717c/x1/w3/7M2ykOsKpauiAKHaPs3/DgeSrG0LUfab
         8Ose0N7c/XzZ9XwlzD+FjOCkXpURJbqVT1KSKERzaGSRVfzA+9iFp14ic+HY63V1tyq0
         BuTMaFj4tr08Mo4wI0qApbw8RePIXX+/Op9ymnBvr6m9srKE60dcW08ZWeTMVFzE+g0V
         ssAB4fRmRosPv9zxQoFr8CZVQIuHRrbZVPxpNtrr5AhHCscnF4IoJuYVKa54tSuzx05w
         xx6g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=nhv/iDT84BBbnRm7vLsRkz2/hFUSIIT6668TUBgavWk=;
        fh=B7tPYpcX5HhiC/yuRuGnw3zvPcl8HsKa13tfX6dsziY=;
        b=N1vQUyd+sSqbEB/WIlrQF6+hdR3l3NUKiUJ1d3y/Du75U111kfy6Hr4iBgWe5/X8vs
         3mEMckCModJ1FLZYfAGScUWgurCRLyPhn1nnYRqlzFydWUCjXuwx7FL684WWAbOWGngH
         5wtdw5U46X2gfH0du7Yf+6mTZpjMAKyz4AiOGS4qRn1Q3/vsRsZaTNy9CHgYz9PyE/xu
         15Ewxit+xP0/a98DDoaYJhn1LXCStB80M2F+0M2GnFagjh9jfi8LaTIDbp0ygqUYz8Zl
         K9PoZGyhbFvQ43YcaSZDhrfmI0uqmSgTNO/CTYddnuVft3EC7wBe53iGHABdw6b2RqZb
         7TgA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1797898151; x=1798502951; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nhv/iDT84BBbnRm7vLsRkz2/hFUSIIT6668TUBgavWk=;
        b=fSky3aNZxBjUye6a42O1d8jH8fAXtPOxsojJrKo990lzPm2KAWIpUyWXqSID7NMnp6
         RGQDyhZFXftNYF1WGq+Q7VPR0pQRdWPrch0bljLNNBzEBr+NHAEgWirqCeOawLmtfYsv
         1N7kCCvywMM6TYEZJ/HrefMr1zx0DXDdKlrKDV4w78O6KDbr219aaSvL1lTzRcy4M2kL
         iaf+2czWooZ4poWlFJJF/mGS55TcajXXkingnAZf75NZIerPBpcN2tIyv3a4qKWPkqTg
         OQmss2j5WoDZH1936Lke+Y7uBdaLmQU+fXII6NVxM7nQXgi05Er0g2fKxV8fOAWAgNAH
         uKJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797898151; x=1798502951;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nhv/iDT84BBbnRm7vLsRkz2/hFUSIIT6668TUBgavWk=;
        b=ehoHx0Fyz26zVgOeKeFR+BXMe7ot+SCEUahzvLLh3IFB1mLbADzFJigGAnxkcMg5+T
         TcVXaJTTp8s4Js8EZjq0ya87XpTvASZhCPcYYNk7vue4fopzn8mR+R/5BiGhIZO3Gojh
         XfkzBrIcom4OGEZgoXKgkZdZF9Cio0yNE3m9Y1vATjN76feZfIJ67gjhqk/CFyhHc9hK
         MfQqkeUT9wEbumbA2ApAe2FldN8PLZfGVLtJ/7xsdn0fboSSWkZSalSD9/rcbK3kd+Ub
         zd7Z1DSIgLQ88aEQoFYN1DdJneO6Ttj0c2O4I3pWUu0zAHFFtIgwVFkYkXxYiaDNMZ57
         /NLw==
X-Forwarded-Encrypted: i=1; AL+hErGEu5nsotesVX70k5/5EAXQZ2CVc1rthFRQMOFpkOu6sPzi//Hx1Udpi1TZ13LRRX/Cl70msz8z3WXrJvx5xHwX1tU4cOE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHTtqKocU8lILh5PH9YuzXRRm4JObrvSP0/uT1uTH5s6RpqXosm
	u7KLgMRM9+7Mt5eaM7G5XX03kPbC+XshUFXandqiHFzk8GobjJoGaAXZ1kEAfadZSonS6Y/GYw+
	zntiuzJgKjydg5xI6BBY7S2rb3JDbJQ9KAj/8SNNz
X-Gm-Gg: AZFdTZd6JELT2Lyu4XTyEq2Q8Cw2eO4R4qQxeXF8GgCeDomPDAFTz1q2rtALnMNIhsg
	55vTFyDewFsZ1CtCYRa8Ya7P9x45lOrr3DLus0IxYQ9anK+Fc6+x09cReyuZ5KRzO5rm15ei/YY
	ECkZjEF3VV8i5eO/thnqjMZZ5MkyK6cNhgpyoQwpCiiKmZIjZxFbXRr/ecOF6Wt/VY+buj6WS+V
	uutccYgg0nGX8428aFJx8MZ7SvPvIqyT1zY++fLK1vDxwHvpZerpzpkx5+0/3iLhypF7P1VMYX/
	/a0q7gNzOmoETrDMsffxfsZ6WpwbHu/jzGsUv5EB8YzCH8S+tyPYbT+q5pWe9YVRIL80pbWK81c
	kaG1fWHS3K24aGz4W6F2fofiLIDlk5jUaj+HhPL4vDZaaygHMHexDGYMrOMCBSM3HAyxUBF21Da
	i/W348hoARuIl4z0Qa3XnJqz8orPPxN+j7N8qa198npmPbIZuOVA==
X-Received: by 2002:a17:902:f546:b0:2f7:20be:8123 with SMTP id
 d9443c01a7336-2f7659e9ea4mr9155985ad.35.1797898150650; Mon, 21 Dec 2026
 16:09:10 -0800 (PST)
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261117101845.2523770-1-mic@digikod.net> <20261117101845.2523770-2-mic@digikod.net>
 <CAHC9VhR=nDNKhGs8zJb1aR+7WUXKb+vdcwKAkUxJhRFuiUkCNA@mail.gmail.com>
 <CAHC9VhSAZakZQjppT9ki75fgzMn5RfE+WFh+jREJU28kNa+g_g@mail.gmail.com>
 <axwoL9x/q2WJSkvN@hallyn.com> <CAHC9VhTV=HD4sOb1YhAJ6Q196DLYLYRUW9mc_4uo+1OyTdPFng@mail.gmail.com>
 <20261219.phepheiYa2ih@digikod.net> <CAHC9VhQz0q5i_hBAmsc7V4Pn92wnsaR7LBZfCgVAaUHyWad57A@mail.gmail.com>
 <20261221.Gie0aere7fiz@digikod.net> <CAHC9VhTQ9kW=x0aW21nBO-ARHD28Lq+bQdUk_q7AA=w=aMzzYw@mail.gmail.com>
 <20261221.laivaiW7eid0@digikod.net>
In-Reply-To: <20261221.laivaiW7eid0@digikod.net>
From: Paul Moore <paul@paul-moore.com>
Date: Mon, 21 Dec 2026 19:08:57 -0500
X-Gm-Features: Aa3M54pVHiJ42XZPmR6KZqPyXzjblUahOX7Z44LPutVBRzxKMjoE1PTvorOY-p4
Message-ID: <CAHC9VhTDvfqtvyVYBYNOmyxgLMRHqRTx_RBC2ALTg9aCs7eomw@mail.gmail.com>
Subject: Re: [PATCH v2 1/6] lsm: Add a capable_lsm hook for capabilities
 guarding an LSM's policy
To: =?UTF-8?B?TWlja2HDq2wgU2FsYcO8bg==?= <mic@digikod.net>
Cc: "Serge E. Hallyn" <serge@hallyn.com>, Casey Schaufler <casey@schaufler-ca.com>, 
	Georgia Garcia <georgia.garcia@canonical.com>, =?UTF-8?Q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
	James Morris <jmorris@namei.org>, John Johansen <john.johansen@canonical.com>, 
	=?UTF-8?B?T25kcmVqIE1vc27DocSNZWs=?= <omosnacek@gmail.com>, 
	Stephen Smalley <stephen.smalley.work@gmail.com>, Christian Brauner <brauner@kernel.org>, 
	KP Singh <kpsingh@kernel.org>, Matt Bobrowski <matt@bobrowski.net>, apparmor@lists.ubuntu.com, 
	bpf@vger.kernel.org, kernel-team@cloudflare.com, linux-kernel@vger.kernel.org, 
	linux-security-module@vger.kernel.org, selinux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 21, 2026 at 5:52=E2=80=AFPM Micka=C3=ABl Sala=C3=BCn <mic@digik=
od.net> wrote:
> On Mon, Dec 21, 2026 at 01:07:17PM -0500, Paul Moore wrote:
> > On Mon, Dec 21, 2026 at 9:34=E2=80=AFAM Micka=C3=ABl Sala=C3=BCn <mic@d=
igikod.net> wrote:
> > > On Sun, Dec 20, 2026 at 12:23:14PM -0500, Paul Moore wrote:
> > > > On Sat, Dec 19, 2026 at 5:34=E2=80=AFPM Micka=C3=ABl Sala=C3=BCn <m=
ic@digikod.net> wrote:
> > > > > On Sun, Dec 13, 2026 at 10:14:05PM -0500, Paul Moore wrote:
> > > > > > On Fri, Dec 11, 2026 at 11:43=E2=80=AFAM Serge E. Hallyn <serge=
@hallyn.com> wrote:
> > > > > > > On Fri, Dec 11, 2026 at 10:54:39AM -0500, Paul Moore wrote:
> > > > > > > > On Fri, Dec 11, 2026 at 10:47=E2=80=AFAM Paul Moore <paul@p=
aul-moore.com> wrote:
> > > > > > > > > On Tue, Nov 17, 2026 at 5:18=E2=80=AFAM Micka=C3=ABl Sala=
=C3=BCn <mic@digikod.net> wrote:
> > > > > > > > > >
> > > > > > > > > > AppArmor, Smack and SELinux check the capabilities that=
 guard their own
> > > > > > > > > > policy (e.g. CAP_MAC_ADMIN, CAP_MAC_OVERRIDE, or CAP_SY=
S_PTRACE for
> > > > > > > > > > Smack's ptrace rule) with cap_capable(), usually follow=
ed by their own
> > > > > > > > > > internal check.  They use cap_capable() instead of capa=
ble() on purpose:
> > > > > > > > > > other stacked LSMs should not have to authorize these c=
apabilities,
> > > > > > > > > > which may mean something else for their security model.=
  This also hides
> > > > > > > > > > these capability uses from LSMs that restrict capabilit=
y use in general:
> > > > > > > > > > a Landlock domain that denies CAP_MAC_ADMIN does not pr=
event a process
> > > > > > > > > > from managing AppArmor policy.
> > > > > > > > > >
> > > > > > > > > > Add security_capable_lsm() for these checks, and a capa=
ble_lsm hook that
> > > > > > > > > > it calls after cap_capable().  Only LSMs that implement=
 this new hook
> > > > > > > > > > see these checks, so LSMs that only implement the capab=
le hook are still
> > > > > > > > > > not asked about another LSM's policy, and the calling L=
SM's own capable
> > > > > > > > > > hook is not called.  The hook gets the LSM_ID_* of the =
LSM whose policy
> > > > > > > > > > the capability guards, so that BPF LSM programs can tel=
l these checks
> > > > > > > > > > apart, and so that an LSM calling the helper can recogn=
ize its own
> > > > > > > > > > checks.  Landlock implements this hook in the next comm=
it.
> > > > > > > > > >
> > > > > > > > > > The new hook changes nothing for current users of the c=
apable hook, and
> > > > > > > > > > only adds a new BPF LSM attach point.  Calling every ca=
pable hook except
> > > > > > > > > > the caller's would not keep this property: BPF LSM prog=
rams attached to
> > > > > > > > > > the capable hook would start seeing, and could deny, th=
ese checks after
> > > > > > > > > > a kernel update, and the other MAC LSMs would be asked =
about another
> > > > > > > > > > LSM's policy again.  A new CAP_OPT_* flag for these che=
cks would have
> > > > > > > > > > the same effect on BPF LSM programs, and would require =
every MAC LSM to
> > > > > > > > > > explicitly ignore the flagged checks.
> > > > > > > > > >
> > > > > > > > > > Cc: Casey Schaufler <casey@schaufler-ca.com>
> > > > > > > > > > Cc: G=C3=BCnther Noack <gnoack@google.com>
> > > > > > > > > > Cc: John Johansen <john.johansen@canonical.com>
> > > > > > > > > > Cc: KP Singh <kpsingh@kernel.org>
> > > > > > > > > > Cc: Matt Bobrowski <matt@bobrowski.net>
> > > > > > > > > > Cc: Paul Moore <paul@paul-moore.com>
> > > > > > > > > > Cc: Serge Hallyn <serge@hallyn.com>
> > > > > > > > > > Cc: Stephen Smalley <stephen.smalley.work@gmail.com>
> > > > > > > > > > Signed-off-by: Micka=C3=ABl Sala=C3=BCn <mic@digikod.ne=
t>
> > > > > > > > > > ---
> > > > > > > > > >  include/linux/lsm_hook_defs.h |  2 ++
> > > > > > > > > >  include/linux/security.h      |  9 +++++++
> > > > > > > > > >  security/security.c           | 47 +++++++++++++++++++=
++++++++++++++++
> > > > > > > > > >  3 files changed, 58 insertions(+)
> > > > > > > > >
> > > > > > > > > My apologies, you had a couple of patchsets in flight wit=
h similar
> > > > > > > > > names and when I was clearing out my review queue I mista=
kenly thought
> > > > > > > > > this was superseeded by the patchset below (based solely =
on the name).
> > > > > > > > > I'll try to get to this today, this weekend, or early nex=
t week.
> > > > > > > > >
> > > > > > > > > https://lore.kernel.org/linux-security-module/20261118145=
217.2551053-1-mic@digikod.net
> > > > > > > >
> > > > > > > > I'm quickly skimming the code and descriptions and I though=
t I would
> > > > > > > > put this out for a quick sanity check: this patchset allows=
 any LSM
> > > > > > > > that registers a security_capable_lsm() to enforce policy o=
n other
> > > > > > > > LSMs when those LSMs call security_capable_lsm()?  Is that =
correct?
> > > > > > >
> > > > > > > Yes.
> > > > > > >
> > > > > > > I was wondering whether there would be objections on those gr=
ounds.  But
> > > > > > > it's what landmark needs (well, wants).
> > > > > >
> > > > > > Yeah, to be honest I'm kinda surprised this was even proposed, =
but I
> > > > > > guess it doesn't hurt to toss an idea out to see if there is an=
y
> > > > > > interest.  However, in this particular case I'm not convinced t=
he new
> > > > > > security_capable_lsm() hook has much value as it is currently
> > > > > > implemented (patch 1/6), and I don't want to change the CAP_MAC=
_ADMIN
> > > > > > behavior in SELinux at this moment (patch 5/6).
> > > > > >
> > > > > > Looking at patch 1/6 and patch 2/6, we see that security_capabl=
e_lsm()
> > > > > > is being introduced as a way of enforcing a capability check on=
 a
> > > > > > specific LSM.  Unfortunately, the only LSM to register a callba=
ck in
> > > > > > this patchset is Landlock, and it ignores the LSM parameter, re=
moving
> > > > > > the only thing that makes this hook unique, effectively turning=
 this
> > > > > > into another security_capable() hook.  This is not a very convi=
ncing
> > > > > > argument for the new hook.
> > > > >
> > > > > The reason for the separate hook is to preserve what the existing
> > > > > capable hook sees. These call sites deliberately use cap_capable(=
) so
> > > > > that existing capable consumers aren't asked to authorize capabil=
ity
> > > > > checks that guard another LSM's policy. Changing the call sites t=
o
> > > > > security_capable() would expose these checks to those consumers,
> > > > > including existing BPF LSM programs. The separate hook keeps the
> > > > > commoncap check and lets interested consumers opt in.
> > > > >
> > > > > Landlock applies the same restriction in both hooks, but the dist=
inction
> > > > > is which consumers are called, not how Landlock decides. Landlock
> > > > > doesn't need the LSM ID, and I'd leave it out unless there's a co=
ncrete
> > > > > use for it.
> > > >
> > > > There is no practical distinction in this patchset, and the argumen=
t
> > > > that this new hook is different from the existing security_capable(=
)
> > > > hook simply because no other LSMs (currently) provide a callback
> > > > implementation is tenuous at best.
> > >
> > > Does that mean that you're ok to just use the security_capable() hook=
?
> >
> > Please re-read my response from December 13th where I said the followin=
g:
> >
> > "If Landlock wants to enforce [spello fixed] capability restrictions
> > on other LSMs, LSMs that have explicitly avoided this in the past, I
> > think Landlock first needs to convince those other LSMs to use
> > security_capable()."
> >
> > > How would current LSMs handle their own capability checks?
> >
> > That is up to the individual LSMs.
> >
> > > > > > Even if Landlock incorporated the specified LSM into the capabi=
lity
> > > > > > check, I'm not convinced this is a good idea, or even in keepin=
g with
> > > > > > the basic concept of capabilities.  If Landlock wants to enfoce
> > > > > > capability restrictions on other LSMs, LSMs that have explicitl=
y
> > > > > > avoided this in the past, I think Landlock first needs to convi=
nce
> > > > > > those other LSMs to use security_capable().
> > > > >
> > > > > Wherever the kernel checks a task's capability to authorize an
> > > > > operation, that check should be subject to LSM mediation. That in=
cludes
> > > > > checks made by SELinux. A direct call to cap_capable() checks the
> > > > > capability without invoking the LSM capability hooks, so other st=
acked
> > > > > LSMs cannot deny that capability use at this call site.
> > > > >
> > > > > In the SELinux case, Landlock would enforce the task's restrictio=
n on
> > > > > using CAP_MAC_ADMIN, not decide what a security context means or
> > > > > whether SELinux policy allows the operation. SELinux would still =
make
> > > > > its own policy decision. I'd keep SELinux in scope for the design
> > > > > discussion: the goal is to mediate the task's use of the capabili=
ty
> > > > > without changing what existing capable consumers see or how SELin=
ux
> > > > > makes its own policy decision.
> > > >
> > > > As I mentioned in my last response, I see no reason to change the
> > > > existing SELinux behavior.
> > >
> > > Do you think SELinux is special wrt capability checks?
> >
> > I think every LSM is allowed its own security model.
>
> Agreed. SELinux decides what its policy allows, and Landlock's model is
> to let a sandbox restrict the use of any capability, regardless of where
> in the kernel it's checked. The question is whether Landlock (or any
> other LSM) should also be able to deny a task's use of CAP_MAC_ADMIN

I believe that question has been answered for some time now:

% cgrep -w --name "cap_capable" --filename-only \
    $(find security/ -type f -not -name "commoncap.c")
security/smack/smack_access.c
security/apparmor/domain.c
security/apparmor/policy.c
security/selinux/hooks.c

... of course if a LSM wants to use security_capable() they are more
than welcome to do so, it just appears that none currently do:

% cgrep -w --name "security_capable" \
    $(find security/ -type f -not -name "commoncap.c")
security/security.c:669:5:int security_capable(const struct cred *cred,

We've been well served over the years by limiting connectivity between
different LSMs, and I'm personally not in favor of changing that for
SELinux at this moment in time.

--=20
paul-moore.com
