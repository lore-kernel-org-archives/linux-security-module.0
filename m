Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797964139;
	b=ASEPLs22kkXnf79B2A2rSUgrwwe3w4hiJje0K9ADpQSkB2xznzYNh+qyud98QOB4e7Yk
	 vGXTUVXLFxTLOkJG6TVkTdoYag/dGaYbCBd9ER7J97CafMFdFGH/tPu5RRqQkjKxYKwie
	 o+D7codgxFZYMPdmuZTN337Jp3YmwWJeIj53kZAwYDZX766W/KcSJ6TPGEeAH++4jR/JA
	 BJSrDvdqApwCC/xYnL6jpLJcLejXivJcpfHQeMlVJKp8uCpqCGJYTyBcl8CD7QEnM00hL
	 t3O54r/4Pkff+fkH4pI7yEVlwxZ9KafPNcbig4+egxp9NQ5DjIIO0LCegbw4dj6c5Kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797964139;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=vaywgefg20n4Yn3jFP+VTVLwzNcsBCxQ0OUvs1+DBRY=;
	b=SEFYv9p5mYv2LO+oCPeelqGjW//QGXCQK50qeeTbwXSZWMh3QnA9E77VZxlm/mSudXls
	 ZxU9EgyDkSSN51M8XUMiHE41E+de8ySlvDJvqR2S5SEiG8w0hvc5HmyLWMILGrl2mgkpP
	 SM1YsfBMfEw+OSyFfOjwGux0j+m4zXo5oIyabNzy3Ft2vHLQnsmVIyXWpI9NrD2kftgwK
	 yo2Kz4fhRIJ4nQhgF4NHO4JXExLFRu394UENrlEDBE0GA6+SY0ffYT1wVbt4plJRA91Vr
	 f+pK1GGHIX/ySGZ1nBf0MqdwMHC+ajbSlnfE9f+dYWbdpoznJwn8aAwSjfemQ4V/2xA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=luxQ+PPm;
	arc=none smtp.remote-ip=209.85.128.181
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFA1A606A31A
	for <linux-security-module@vger.kernel.org>; Tue, 22 Dec 2026 18:28:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFA1A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=luxQ+PPm
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b8f515db4bso9774147b3.3
        for <linux-security-module@vger.kernel.org>; Tue, 22 Dec 2026 10:28:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797964137; x=1798568937; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vaywgefg20n4Yn3jFP+VTVLwzNcsBCxQ0OUvs1+DBRY=;
        b=luxQ+PPmPEBIqp8sevqndosPs6Ecki8pAjSrHMmPo8hf0kV8bqI1GjkHz6qAXg3imT
         9U2o2/0pXxGJkUadgbWotDzRyp1CxbNaPmsAESe7l83SvTXtpkKQIyJoHqXWyTDlwJFP
         aTptcwOsSAo/o/BGzWqTKcHqsVX7AAs+VomKFpgpC6/wVqyPERT70KoVmDjbfUuRnNG7
         C4Ri08xXC85EVXN5u/XBEbolTuIqPRtld6x7H1FTnqzRxK8FmpSWCn8ddLUBn7bAWM/0
         7jnPCVygDqDIr9o+77V8CIECLId20lXOxltKUR1QbmJu1+0RU9OVsNjd6XDZ0rezsOBV
         eLnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797964137; x=1798568937;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=vaywgefg20n4Yn3jFP+VTVLwzNcsBCxQ0OUvs1+DBRY=;
        b=gPUfuE6Sr3+MsIW1OsRrRcdTA4GHsKJl/+OthRhQqURJwS2RQm7HDhVm/7JKWFAbaE
         hT/YwtM+ScEPs622mjKYSiFzmJ18EX6XVjbIRcG0uKRCAzN/OyGCaAQSO/Jd80YUjbtD
         te66nN4+xardqsV4egIBNEckXLB3Ao3h2xVcT7G22boAIgBGZaikIEbOVW7mBwl2aeYV
         4i2admCEssJDkjZ4uUZSik27q8UEhfLW/O+RP+d+Wgatgh9aJOsozZ3Xf982r1jZvvsH
         0nDVF0DTljQS2Sod5mpu+/ODzC29SzDHzbo3vQK1IuwoWrr1lwEeRa1PV9crPmw4+JuQ
         QYBw==
X-Forwarded-Encrypted: i=1; AL+hErEa7Nap/LVEwljwJGkflgjC0vA3jw2Yg6elGrbiwvrICbLK1sas+/q7bIRSx9oolcXxY8A6VV4pu4b9LHHHjmN9R6dN1Rg=@vger.kernel.org
X-Gm-Message-State: AB4q+uH3xpuJWrhLkpMHBgJpldPQh55vQu9Pt38tR9o+yaP3uezo4yea
	VBKk5wFg9wzKX1tuo6Gj7Z7lkW6kg6/40shhdbiHP4/Y0fBFT+BxU0QR
X-Gm-Gg: AZFdTZdVGlDNZH3J4359Eu0YUqePI27tRg28PxWvwXhRhfU9Cf+19rgV+MAkiVvvO/0
	8a+kSRID32X/2Th/y4QbMQVsBSlMV65RnlrpijeieIDzuyZfkv3n7rB4AbI1G4UuLxMowdwer20
	F4GD65orb4rscZ3yu4gRbIanYkLMyr6EOoBalQrb6QqCwRA1l4Cl12i06gg6uxOl/SBGQTHHay6
	Ef498IJnF+G9lS6aq7A2YygB7KWBskvPh5/j4hMVX6XQ0SfHmdfLSzQsVNGpDjzz/OOsdlieFnO
	vHCOKn1CwFtfku3MboaIh8UmZmICNlm0kbcez3xBnqY/kY95rXGId23g1V+T+n9RhaWHyvX3AJK
	Aj/134TJ2SptM4j1gRGjQ/xlDNkgR5YFoV5WxiNZWV2pr/WlbL8ShCII2qpdATfQoBb+ddvxeN3
	z+r6xOqdcoU3VEM7I+3eH5dWcqtI6PYCGI9kfWPrmNN4000egUOGOs+NsfZm461Jd6YzQVCpYj8
	Gq9u9AniUsTudXyRwZMfTe7NmNy5ueqXsaucTTeasZ9dkUb59l/NQHok586IbC9Qiw9z2VqLiFe
	goqmIIdm/h3jWHcEmIkkuyVpndAgDnvh8HBVj8F1Y9Z00DxULl8+8LhF
X-Received: by 2002:a05:690c:e3c4:b0:8b9:128f:3fb5 with SMTP id 00721157ae682-8b91935f02cmr10105877b3.51.1797964137292;
        Tue, 22 Dec 2026 10:28:57 -0800 (PST)
Received: from suesslenovo ([24.176.128.175])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681d94e62f0sm4471656d50.20.2026.12.22.10.28.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 10:28:56 -0800 (PST)
Date: Tue, 22 Dec 2026 13:28:56 -0500
From: Justin Suess <utilityemal77@gmail.com>
To: Tingmao Wang <m@maowtm.org>
Cc: =?utf-8?Q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>, 
	linux-security-module@vger.kernel.org, =?utf-8?Q?G=C3=BCnther?= Noack <gnoack3000@gmail.com>
Subject: Re: [RFC PATCH v1 00/19] Landlock: mutable domains
Message-ID: <ayq3dKIeEJ12vRxS@suesslenovo>
References: <20261221145202.843816-1-m@maowtm.org>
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
In-Reply-To: <20261221145202.843816-1-m@maowtm.org>

On Mon, Dec 21, 2026 at 02:51:34PM +0000, Tingmao Wang wrote:
> Hi!
> 
Howdy,

Sorry for absense for I took a break for a bit working on other
non-kernel projects!

Planning on doing a bit of review to get back in the swing of things...

> Back in October I presented the proposals for adding supervisor features to
> Landlock [1], in which I described two remaining stages of work: mutable
> domains, and supervisor notification.  This patch series implements mutable
> domains, which can be useful on its own, while the supervisor notification
> work will follow in a future series.
> 
> v0: https://lore.kernel.org/all/6981cdab-dcff-47fc-a236-1890f9bc9c55@maowtm.org/
> 
> The motivations listed in [1] and [2] (back in 2025) are still relevant.
> In addition to that, sandboxing of AI runtimes has become a pressing topic,
> and various approaches to achieve dynamic detection and permissions have
> popped up, e.g. with eBPF, seccomp-unotify, overlayfs or bind mounts [3, 4,
> 1].  This series is part of the Landlock Supervise project, to enable any
> unprivileged application to create interactive sandboxes through Landlock,
> without resorting to syscall introspection like seccomp-unotify or ptrace.
> 
> Patch 14 implements a basic demo sandboxer that dynamically reloads
> Landlock FS rules from a config file, for example:
> 
>     root@7-4-0-rc5-dev-00052-gf623fd9a1c47 ~# cat /config.yaml
>     # Allow read-only access to system paths
>     ro /usr
>     ro /lib
>     ro /etc
> 
>     rw /dev/null # useful for shells
>     rw /proc # ptrace control still limits access to other processes
> 
>     rw /config.yaml # for ease of demo, obviously you wouldn't do this for real
> 
>     root@7-4-0-rc5-dev-00052-gf623fd9a1c47 ~# /supervisor_sandboxer /config.yaml bash
>     Supervisor: Added read access for /usr
>     Supervisor: Added read access for /lib
>     Supervisor: Added read access for /etc
>     Supervisor: Added read-write access for /dev/null
>     Supervisor: Added read-write access for /proc
>     Supervisor: Added read-write access for /config.yaml
>     Supervisor: Config reloaded, 6 rules active
>     Supervisor: Child process started (PID 375)
>     Supervisor: Monitoring config file for changes...
>     Executing the sandboxed command...
>     root@7-4-0-rc5-dev-00052-gf623fd9a1c47:/# echo test > /tmp/test
>     bash: /tmp/test: Permission denied
>     root@7-4-0-rc5-dev-00052-gf623fd9a1c47:/# echo 'rw /tmp' >> /config.yaml
>     Supervisor: Config file changed, reloading rules...
>     Supervisor: Added read-write access for /tmp
>     Supervisor: Config reloaded, 7 rules active
>     root@7-4-0-rc5-dev-00052-gf623fd9a1c47:/# echo test > /tmp/test
>     root@7-4-0-rc5-dev-00052-gf623fd9a1c47:/# cat /tmp/test
>     test
>     root@7-4-0-rc5-dev-00052-gf623fd9a1c47:/# truncate -s -8 /config.yaml
>     Supervisor: Config file changed, reloading rules...
>     Supervisor: Removed all access for /tmp
>     Supervisor: Config reloaded, 6 rules active
>     root@7-4-0-rc5-dev-00052-gf623fd9a1c47:/# echo test > /tmp/test
>     bash: /tmp/test: Permission denied
> 
> The overall architecture remains the same as v0, which has been discussed
> previously with Mickaël, and was presented in [1].  We introduce the
> concept of "supervisor" and "supervisee" rulesets, where rules in the
> supervisee ruleset are flattened into the domain after
> landlock_restrict_self(), but rule updates in the supervisor ruleset can be
> "committed" into an already active domain dynamically.  The two rulesets
> internally have the same sets of handled and quieted access and scope bits.
> When an access request is evaluated for processes in such supervised
> domains, the access is allowed if, for each layer, either the supervisee or
> the supervisor ruleset of that layer allows the access.
> 
> It is worth noting that, with this patch series, even though the rules in a
> Landlock domain are mutable, restricting into a domain is still
> irreversible, and there is no way for a restricted process to gain
> additional access without cooperation from the supervisor (as defined by
> who holds the supervisor FD) of the layer that denied the access.  A
> supervisor cannot "override" previous layers - access is still denied if an
> earlier layer does not grant access, even if a later layer's supervisor
> ruleset allows it.
> 
> [1]: https://www.youtube.com/watch?v=cCfP9cwRdD8
> [2]: https://lore.kernel.org/all/cover.1741047969.git.m@maowtm.org/
> [3]: https://arxiv.org/pdf/2611.41839
> [4]: https://github.com/multikernel/sandlock
> 
> 
> (Hidden) kernel config
> ----------------------
> 
> I've decided for this series to follow what CONFIG_SECURITY_LANDLOCK_LOG
> does, and introduced a new config CONFIG_SECURITY_LANDLOCK_SUPERVISE that
> is just an alias for SECURITY_LANDLOCK_LOG, although now that I think about
> it, mutable domains alone do not really depend on the logging
> infrastructure, only notifications (and even that might be written in a way
> that does not require bringing in the logging / tracing code?).  I've
> decided to keep it for now for this RFC but can remove it if it turns out
> to be unnecessary.
>
I'd lean toward dropping this. As you say, mutable domains don't really depend on
the logging code, so tying them to it makes the feature disappear on kernels built
without LANDLOCK_LOG for no functional reason.

That also complicates feature detection for userspace, and gives us another
configuration to test.
> 
> uAPI
> ----
> 
> The following Landlock uAPI changes are introduced:
> 
> - landlock_create_ruleset() now accepts a LANDLOCK_CREATE_RULESET_SUPERVISOR
>   flag that will cause it to create a supervisor ruleset FD (as opposed to
>   a regular ruleset FD).
> 
> - A supervisor ruleset FD can be used with landlock_add_rule() but not
>   landlock_restrict_self().  It can also be used with ioctl() with the
>   following commands:
>   - LANDLOCK_IOCTL_GET_SUPERVISEE_RULESET to get a FD for a new supervisee
>     ruleset tied to this supervisor ruleset.
>   - LANDLOCK_IOCTL_COMMIT to commit pending supervisor ruleset changes so
>     that they become effective in domains tied with the supervisor.
> 
> - For all kinds of rulesets, landlock_add_rule() now accepts the
>   LANDLOCK_ADD_RULE_INTERSECT flag, which will cause it to remove any
>   accesses already present in the matching rule in this ruleset that are
>   not listed by the caller in the provided rule_attr.
> 
> LANDLOCK_IOCTL_COMMIT is new in this version.  It was originally proposed
> that we will have a LANDLOCK_ADD_RULE_COMMIT_SUPERVISOR flag for this, but
> I've decided that having a separate ioctl is cleaner.  See the notes on
> patch 4 for more detailed rationale.
> 
> Example usage:
> 
>     /*
>      * This landlock_ruleset_attr controls the handled/quiet/scope bits for
>      * this layer (internally shared by both the supervisor and supervisee
>      * rulesets).
>      */
>     struct landlock_ruleset_attr attr = {
>         .handled_access_fs = ...,
>         /* ... */
>     };
> 
>     /* All FDs returned by landlock_create_ruleset() default to CLOEXEC */
>     int supervisor_fd = landlock_create_ruleset(
>         &attr, sizeof(attr), LANDLOCK_CREATE_RULESET_SUPERVISOR);
>     if (supervisor_fd < 0)
>         perror("landlock_create_ruleset");
> 
>     /*
>      * supervisor_fd can then be passed to landlock_add_rule, but it does not
>      * work with landlock_restrict_self.  Not working for restrict_self means
>      * that if a sandboxer accidentally passes the supervisor fd to the child,
>      * it would not work in the same way as the supervisee fd, and therefore
>      * the error is more discoverable.
>      */
>      if (landlock_add_rule(supervisor_fd, ...) < 0)
>         perror("landlock_add_rule");
> 
>      /*
>       * Any changes to the supervisor ruleset must be committed, even before
>       * any child calls landlock_restrict_self().  Without committing, the
>       * supervisor ruleset still behaves as if it is empty.
>       */
>      if (ioctl(supervisor_fd, LANDLOCK_IOCTL_COMMIT, /* flags= */ 0) < 0)
>         perror("ioctl(LANDLOCK_IOCTL_COMMIT)");
> 
>     /* Creates the supervisee ruleset */
>     int supervisee_fd = ioctl(supervisor_fd,
>             LANDLOCK_IOCTL_GET_SUPERVISEE_RULESET, /* flags= */ 0);
>     if (supervisee_fd < 0)
>         perror("ioctl(LANDLOCK_IOCTL_GET_SUPERVISEE_RULESET)");
> 
>     pid_t child = fork();
>     if (child == 0) {
>         /* The supervisor should not leak supervisor_fd to any untrusted code. */
>         close(supervisor_fd);
>         if (landlock_restrict_self(supervisee_fd, LANDLOCK_RESTRICT_SELF_NO_NEW_PRIVS) < 0) {
>             perror("landlock_restrict_self");
>             exit(EXIT_FAILURE);
>         }
>         execve(...);
>         perror("execve");
>     } else {
>         close(supervisee_fd);
>         /*
>          * Here, the supervisor can add rules via landlock_add_rule(), Or
>          * remove rules via landlock_add_rule() with
>          * LANDLOCK_ADD_RULE_INTERSECT.
>          *
>          * Added rules don't come into effect until a commit is performed.
>          */
>          if (ioctl(supervisor_fd, LANDLOCK_IOCTL_COMMIT, /* flags= */ 0) < 0)
>             perror("ioctl(LANDLOCK_IOCTL_COMMIT)");
>     }
> 
> 
> Optional accesses
> -----------------
> 
> Optional access (truncate and ioctl) handling is tricky and has multiple
> options, but this series takes the most straightforward approach where an
> FD's optional accesses are completely determined at FD open time, and even
> when future supervisor rules allow more optional access on a file, already
> opened FDs are not affected and optional accesses which were not granted
> initially will still be denied.
> 
> As such, no changes specifically for optional accesses are needed in this
> series.  The rest of this section describes motivation and what we can do
> for notifications in the future.
> 
> Initially, I considered supporting dynamic allowing of optional access on
> an already open FD by rechecking the supervisor ruleset committed rules.
> The motivation for this was to allow a supervisor, once the notification
> feature lands, to dynamically find out about requested optional accesses
> (probably more relevant for ioctl, whereas truncate permission is usually
> granted along with write).  However, neither way I can think of to do this
> is clean enough:
> 
> - We can redo the path walk on an attempted but denied optional access, but
>   if the file is moved in between opening and this access evaluation, the
>   resulting semantic becomes inconsistent with the non-supervised case
>   (e.g.  the existing FD will "gain" optional accesses that are on the
>   destination directory as supervisor rules, and this will happen
>   regardless of whether the rule was there to begin with, or added after
>   the FD open, even though currently with regular rulesets, this does not
>   let that FD gain the originally denied optional accesses).  An uncareful
>   implementation can also result in regular rulesets behaving this way too.
> 
> - On a file open in a supervised domain, we can store the landlock objects in
>   the path from the leaf inode to the root, and on optional access
>   evaluation, re-check the supervisor rules for all these objects in the
>   current domain. This is also problematic because it requires allocating a
>   potentially unbounded length array on file open.
> 
> Therefore I'm now leaning towards an approach where we do not try to
> dynamically apply rule changes to an opened file's optional accesses, and
> instead we always allow optional accesses allowed at the time the file was
> open (from supervisor and supervisee rulesets), and when we later implement
> notification, have a separate notification type and approval mechanism for
> requested optional accesses on existing FDs that is completely separate
> from rulesets.  For example, at file open time, for each optional access,
> if the only layers denying the access are supervised layers which do not
> have that file's optional access quieted, we store a bitmask of layers that
> denied that access, and on attempt to use the optional access, we ask these
> supervisors for "approval", after which the landlock_file_security is
> updated with any approvals (and supervisor cannot "take away" such
> approvals).  The supervisor can then use its own policy to decide what
> happens to moved files etc.
> 
> 
> Self supervision
> ----------------
> 
> I'm not sure whether we should do anything to prevent "self supervision",
> where a restricted process still has the supervisor FD and can make rule
> modifications / approve more accesses for itself.  It is not very hard to
> do (essentially we check at LANDLOCK_IOCTL_COMMIT time that the caller is
> not in a Landlock domain supervised by the supervisor it is trying to
> commit to), but I think it can be argued that this might be a useful
> feature for non-security use cases, and with a proper user space library
> (which users are encouraged to use anyway, over raw syscalls) that knows to
> close the supervisor FD after landlock_restrict_self(), plus the fact that
> FDs returned by landlock_create_ruleset() are O_CLOEXEC, and a supervisor
> FD cannot be used with landlock_restrict_self() anyway, the likelihood of
> an unintentional exposure of a supervisor FD to an untrusted child is low.
> 
> Non-security use cases I can think of include an application using this
> feature (plus the future notification feature) to track what files it
> itself (or library code it runs) needs access to, writing succinct Landlock
> selftests for this feature that do not require cooperation between two
> threads, etc.
> 
> An uncareful application doing self-supervision may deadlock on itself if
> the approval path requires further Landlock access, but this is not a
> concern for the kernel as these tasks are always killable, and an
> application can already deadlock itself by waiting on pipes etc, so we're
> not introducing any novel state here.
I don't think the kernel needs to prevent this, as you say.

Holding the supervisor FD is what grants the authority, and it's CLOEXEC
by default.

Documentating that leaking it to the sandboxed task should be avoided is
enough to defeat that concern.
> 
> 
> How will this work with notifications later?
> --------------------------------------------
> 
> Merging this alone will permanently create a mode to use Landlock with
> supervisors where the supervisor does not actually listen for
> notifications, which means that notifications thus have to have another
> enablement flag.  This is not a big problem tho, because Landlock always
> has to handle the case where nobody is receiving notifications anyway (e.g.
> all supervisor FDs closed).  We could later introduce a flag like
> LANDLOCK_CREATE_RULESET_NOTIFICATION (must be used with
> LANDLOCK_CREATE_RULESET_SUPERVISOR) to enable notifications.
> 
> The question of uAPI shape with notifications as written in [v0] still
> stands.  In addition to that, as I've mentioned in the talk [1], while
> mutable domains work perfectly with io_uring, making blocking notifications
> work with io_uring is more involved.
> 
> [v0]: https://lore.kernel.org/all/6981cdab-dcff-47fc-a236-1890f9bc9c55@maowtm.org/
> [1]: https://www.youtube.com/watch?v=cCfP9cwRdD8
>  
> 
> Performance
> -----------
> 
> This series should not regress performance for regular (non-supervised)
> domains, thanks to fast paths for non-supervised case based on a flag in
> the landlock_hierarchy (see e.g. the check_paths() wrapper).  A brief
> benchmark showed that for non-supervised domains, the difference between
> the base kernel and one with this series applied is within noise (~10 ns).
> I can do a more proper benchmark if needed, running on bare metal with no
> neighbouring loads etc.
> 
> Overhead for supervised domains is roughly 20ns, out of ~800 ns total for
> the openat() on paths of 29 depth.  (This overhead does not depend on the
> depth.)
> 
> 
> Other changes
> -------------
> 
> A supervisor now cannot be in multiple layers within the same domain, to
> ensure reasonable atomic semantics and remove edge cases for future
> notification work.  Trying to call landlock_restrict_self() with a
> supervisee ruleset tied to a supervisor that is already tied to a layer in
> the current Landlock domain returns EINVAL.
>
Thanks for this patchset!

More to follow

Justin
> Tingmao Wang (19):
>   landlock: Define structure and config option for supervisor
>   landlock: Split inherit_tree into copy_rules and copy_ruleset
>   landlock: Implement the commit operation for a supervisor ruleset
>   landlock: Implement uAPI for creating and committing to supervisor
>     rulesets
>   landlock: Tie shared supervisor state with domains
>   landlock: move arguments for is_access_to_paths_allowed() into a
>     struct
>   landlock: Refactor find_rule(domain) as
>     landlock_find_rule(landlock_rules)
>   landlock: Check supervisor ruleset for non-refer FS accesses
>   landlock: Check supervisor ruleset for FS refer access
>   landlock: Check supervisor ruleset for network access
>   landlock: Check supervisor ruleset for cap and ns permissions
>   landlock: Implement LANDLOCK_ADD_RULE_INTERSECT
>   landlock: Add tracing for the intersect flag
>   samples/landlock: Update sandboxer and add supervisor_sandboxer
>   selftests/landlock: Add tests for basic operation of supervisor
>     rulesets
>   selftests/landlock: Add supervisor tests for FS rules
>   selftests/landlock: Add supervisor tests for net rules
>   selftests/landlock: Add supervisor tests for permission rules
>   selftests/landlock: Add tests for LANDLOCK_ADD_RULE_INTERSECT on
>     non-supervised rulesets
> 
>  Documentation/security/landlock.rst           |   26 +-
>  .../userspace-api/ioctl/ioctl-number.rst      |    1 +
>  Documentation/userspace-api/landlock.rst      |   77 ++
>  include/trace/events/landlock.h               |   19 +-
>  include/uapi/linux/landlock.h                 |   91 ++
>  samples/landlock/.gitignore                   |    1 +
>  samples/landlock/Makefile                     |    2 +-
>  samples/landlock/sandboxer.c                  |    8 +-
>  samples/landlock/supervisor_sandboxer.c       |  674 ++++++++++
>  security/landlock/Kconfig                     |    6 +
>  security/landlock/Makefile                    |    3 +
>  security/landlock/domain.c                    |  202 ++-
>  security/landlock/domain.h                    |  100 +-
>  security/landlock/fs.c                        |  469 ++++---
>  security/landlock/log.c                       |   45 +-
>  security/landlock/net.c                       |   14 +
>  security/landlock/ruleset.c                   |  477 ++++++-
>  security/landlock/ruleset.h                   |   17 +
>  security/landlock/supervisor.c                |  490 +++++++
>  security/landlock/supervisor.h                |  182 +++
>  security/landlock/syscalls.c                  |  297 ++++-
>  tools/testing/selftests/landlock/base_test.c  |    4 +-
>  tools/testing/selftests/landlock/cap_test.c   |  356 +++++-
>  tools/testing/selftests/landlock/fs_test.c    | 1127 +++++++++++++++++
>  tools/testing/selftests/landlock/net_test.c   |  446 +++++++
>  tools/testing/selftests/landlock/ns_test.c    |  299 ++++-
>  .../selftests/landlock/supervisor_test.c      |  206 +++
>  tools/testing/selftests/landlock/trace.h      |    6 +-
>  .../selftests/landlock/trace_fs_test.c        |   26 +-
>  tools/testing/selftests/landlock/trace_test.c |   23 +-
>  30 files changed, 5370 insertions(+), 324 deletions(-)
>  create mode 100644 samples/landlock/supervisor_sandboxer.c
>  create mode 100644 security/landlock/supervisor.c
>  create mode 100644 security/landlock/supervisor.h
>  create mode 100644 tools/testing/selftests/landlock/supervisor_test.c
> 
> 
> base-commit: 72f1b2f6248c1dad29624e0eee904310fce09adf
> prerequisite-message-id: <20261221144714.842853-1-m@maowtm.org>
> -- 
> 2.56.1
