Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797865864;
	b=jJtOJQcJTCU3TD8QY107DRq905hGH8YABbb+JTdnKtQErg6h7nN9nwwBeXXsthgHSRrj
	 OSEyrk2EbFZSPaSjR7+z5Z7PjIU55ZH5gG27NbtuJ7JhAUblzlluhHbbF0xNWM0r29bhK
	 uSCzdQd0RRYCuamGDdHmlnqttikrMlHjmR7SGMActZvLB9qSiIQ39Hhr8qIVxGeSzsivO
	 DJDdCEH6PeVEiojxlxkw3gYks1nTQp5rk7NSwRwekp2YXX4oPAcV1PLnkUBQEa2fdEhgy
	 8oOA6NyXq/x88qsje8wuo+2c1+nYNSh/4qerSdIRvVPZPka48JSJNHSZxQ4eiXUBIdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797865864;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/hW6UWA3+roNDbtWZDml7pvXMtIqxx86GPCPZ4P9WD0=;
	b=umm4cv7abR4CueJenxiho+ij2KoPb81/JV3ITs04EkQ3OSuVoZL/Wc9gGGmrZdWoj6xn
	 ICEHyeB3zQYCH/4A8mOw3rhqPf/x/7l01NtEc61lS8klPEuIlDBe4jQNn+SwGvMFGFH41
	 GTRDZ/K/hJmyi+efqB0fd0GuTF8tDqOukUGQFn6ZP4jwVC/lC7jiWjOsrYsUdMGmUocEO
	 VrAMimFJ+0ylUe14TAMjmmGIJKO4hpO0V4rRuWtqDeP27wTUW0d66V3CdfF8qgjrl3wuo
	 bJva4tTjz60eCjW7MqcbgFPz5aG1Huxi81tKk0AqK4Uo8rlCRfWqdNqCuEjZ+YKRWcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gB+4j0SN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EBA2606A333
	for <linux-security-module@vger.kernel.org>; Mon, 21 Dec 2026 15:11:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gB+4j0SN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 54C971F000DE
	for <linux-security-module@vger.kernel.org>; Mon, 21 Dec 2026 15:11:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797865864;
	bh=/hW6UWA3+roNDbtWZDml7pvXMtIqxx86GPCPZ4P9WD0=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=gB+4j0SN6u0on7me4SiWWYfGecT2ag2rBxBYJNAxwl9kQTHB1UPiRdoMKAjzpfob6
	 qL6t9Wy2Ve2usjV0Dkw0RyIqaQmE9A2olfpkbKgw8d1n8xFxj0Ssx70GhiLlFI53CK
	 biTRIUIEIdCHJCXS00V/214Ta9e1qFSkAzBUS2Gd3qE53xcZnZHmgcH5fwikPFQRRM
	 glsTDlzpQHlNsDByp2Izjphq5qYkrRYbrXyS+Okb63sNtA+Y0jChpgkmAgzC1pxfW7
	 kUCteP+CtLiC8HoDSK6KQBD7trW32JqkR55b++oTTM58Ayp7bGAI8Yh9z95/OB/L4G
	 5tYVzI3HRHQNg==
Message-ID: <sashiko-outbox-281866@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v1 14/19] samples/landlock: Update sandboxer and add
 supervisor_sandboxer
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261221145202.843816-15-m@maowtm.org>
References: <20261221145202.843816-1-m@maowtm.org>
 <20261221145202.843816-15-m@maowtm.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 15:11:03 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] samples/landlock: pathname-keyed tracking causes inode desync
  and TOCTOU
- [Low] samples/landlock: case 12 skips ABI upgrade hint in sandboxer.c
  main()
- [Low] samples/landlock: line splitting, space truncation, and
  unchecked ferror()
- [Low] samples/landlock: config reload race and stale IN_IGNORED in
  main()
- [Low] samples/landlock: reload error silently stops monitoring in
  main()
- [Low] samples/landlock: incomplete inotify watch in
  open_and_watch_config()
--

commit 08594937cb28444d120cf649065d5e9e1cb7b8c2
Author: Tingmao Wang <m@maowtm.org>

samples/landlock: Update sandboxer and add supervisor_sandboxer

This commit bumps LANDLOCK_ABI_LAST to 13 in samples/landlock/sandboxer.c
and adds a new supervisor_sandboxer sample that reads filesystem access
rules from a configuration file and reloads them on inotify events.

> diff --git a/samples/landlock/sandboxer.c b/samples/landlock/sandboxer.c
> index 1362f08ff14b9..057af81f61c04 100644
> --- a/samples/landlock/sandboxer.c
> +++ b/samples/landlock/sandboxer.c

[ ... ]

> @@ -787,6 +787,12 @@ int main(const int argc, char *const argv[], char *c=
onst *const envp)
>  			"provided by ABI version %d (instead of %d).\n",
>  			LANDLOCK_ABI_LAST, abi);
>  		__attribute__((fallthrough));
> +	case 12:
> +		/*
> +		 * Supervisor support added in ABI 13 (which is not supported by this
> +		 * sandboxer, so no changes needed)
> +		 */
> +		__attribute__((fallthrough));
>  	case LANDLOCK_ABI_LAST:
>  		break;
>  	default:

[Severity: Low]
Does placing case 12 after the fprintf() in case 11 skip the kernel
upgrade hint on ABI 12 kernels?  Moving case 12 above the fprintf()
would keep the hint printed for all ABIs below LANDLOCK_ABI_LAST.

> diff --git a/samples/landlock/supervisor_sandboxer.c b/samples/landlock/s=
upervisor_sandboxer.c
> new file mode 100644
> index 0000000000000..56c105c92587e
> --- /dev/null
> +++ b/samples/landlock/supervisor_sandboxer.c

[ ... ]

> +static struct rule_entry *tracked_ruleset_find(struct tracked_ruleset *r=
s,
> +					       const char *pathname)
> +{
> +	size_t i;
> +
> +	for (i =3D 0; i < rs->len; i++) {
> +		if (strcmp(rs->entries[i].pathname, pathname) =3D=3D 0)
> +			return &rs->entries[i];
> +	}
> +	return NULL;
> +}

[Severity: Medium]
Can matching tracked rules by pathname string desynchronize
tracked_ruleset from the kernel ruleset?

The kernel keys filesystem rules by inode in landlock_append_fs_rule(),
not by pathname.  If a config edit changes a path spelling (for example,
/tmp to /tmp/) or removes one of two aliases, load_and_apply_config()
adds the new entry and then intersects allowed_access =3D 0 on the old
pathfd, erasing the kernel rule while tracked_ruleset keeps the new
entry and skips restoring it on later reloads.

Separately, if a configured path is replaced or a symlink is retargeted
between reloads, tracked_ruleset_find() reuses the cached pathfd and
is_dir flag, applying permission updates to the stale inode instead of
the current path.  Keying entries by (st_dev, st_ino) and re-opening
paths on reload would avoid both issues.

[ ... ]

> +	while (fgets(line, sizeof(line), f)) {
> +		struct rule_entry *entry;
> +		char access_type[16];
> +		char path[PATH_MAX];
> +		const char *p =3D line;
> +		__u64 new_access;
> +
> +		while (isspace((unsigned char)*p))
> +			p++;
> +		if (*p =3D=3D '\0' || *p =3D=3D '#')
> +			continue;
> +
> +		if (sscanf(p, "%15s %4095s", access_type, path) !=3D 2) {
> +			fprintf(stderr, "Invalid config line: %s", line);
> +			continue;
> +		}

[ ... ]

> +	fclose(f);
> +
> +	/* Remove rules that are no longer present in the config. */

[Severity: Low]
Can overlong config lines or paths with spaces be misparsed into active
rules here?

fgets() reads up to MAX_LINE_LENGTH - 1 bytes without draining to a
newline, so the continuation of a comment longer than 4095 bytes is
parsed on the next iteration as a live rule (and long paths are
truncated to a shorter prefix).

sscanf() also stops at the first whitespace, silently truncating a path
containing spaces to its prefix instead of preserving or rejecting it.

Finally, ferror(f) is not checked before fclose(f), so a mid-file read
error removes all remaining rules and commits a truncated ruleset.

[ ... ]

> +		watchd =3D inotify_add_watch(inotify_fd, config_path,
> +					   IN_CLOSE_WRITE | IN_MOVE_SELF |
> +						   IN_DELETE_SELF | IN_ONESHOT);
> +		if (watchd >=3D 0) {
> +			fd =3D open(config_path, O_RDONLY | O_CLOEXEC);
> +			if (fd >=3D 0)
> +				return fd;
> +			const int open_err =3D errno;
> +
> +			inotify_rm_watch(inotify_fd, watchd);
> +			errno =3D open_err;
> +		}

[Severity: Low]
Can atomic-rename updates to config_path be missed permanently when the
old inode stays alive?

On rename(tmp, config_path), fsnotify_move() sends FS_ATTRIB rather than
FS_MOVE_SELF to the overwritten target, and FS_DELETE_SELF is suppressed
while another open fd or hardlink holds the old inode (or when
config_path is a replaced symlink).  Without IN_ATTRIB or a parent
directory watch, the supervisor remains watching the obsolete inode and
misses all subsequent updates.

Because inotify_add_watch() and open() resolve config_path separately
without comparing inodes, a replacement between the two calls can also
leave the watch on the old inode while loading the new file.

On open() failure, inotify_rm_watch() queues an IN_IGNORED event that
main() does not filter out, causing a spurious reload.

[ ... ]

> +		if (read(inotify_fd, event_buf.buf, sizeof(event_buf.buf)) <
> +			    0 &&
> +		    errno !=3D EAGAIN) {
> +			perror("read inotify");
> +			break;
> +		}
> +
> +		fprintf(stderr,
> +			"\nSupervisor: Config file changed, reloading rules...\n");

[Severity: Low]
Can reloading immediately on any inotify event commit an empty or
partially written config file and cause transient EACCES failures in
the child?

Editor                          Supervisor
rename(config, config~)
                                poll() wakes on IN_MOVE_SELF
                                open_and_watch_config() -> ENOENT
open(config, O_CREAT | O_TRUNC)
                                open_and_watch_config() opens empty file
                                load_and_apply_config()
                                  LANDLOCK_IOCTL_COMMIT  <-- revokes rules
write(config, ...)
close(config)

Until the editor closes the file and triggers IN_CLOSE_WRITE, the child
runs with the missing rules revoked.

Also, inotify_handle_inode_event() queues the primary event before
IN_ONESHOT teardown queues IN_IGNORED, so a single read() without
filtering IN_IGNORED can wake poll() again and trigger a spurious second
reload.

> +
> +		config_fd =3D
> +			open_and_watch_config(config_path, inotify_fd, pidfd);
> +		if (config_fd < 0)
> +			break;
> +
> +		if (load_and_apply_config(config_fd, supervisor_fd, &tracked,
> +					  ruleset_attr.handled_access_fs) < 0)
> +			break;
> +	}
> +
> +out_wait:
> +	if (waitpid(child, &status, 0) < 0) {

[Severity: Low]
Should a watch, open, or commit failure during reload silently stop
config monitoring?

Breaking out of the loop falls through to waitpid() without logging
that monitoring ended, leaving the child running under stale rules for
the rest of its lifetime and overwriting ret with the child's exit
status.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221145202.8438=
16-1-m@maowtm.org?part=3D14
