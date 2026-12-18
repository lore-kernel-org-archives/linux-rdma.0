Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797624432;
	b=BjhdrNMXyXWq6GnsjAsXo7WXjgdqcsHQT6E9ZxzqVw/x0oQ6yEGjkju01W4qNH7dWXx6
	 0T5P1OHAFDiL/010BGO5wppc5zsWboHbtwZjt+EXIl1NSwdsqRXv3Jz+ZWSgpnGjuQeK7
	 xITFXUwFkZf9zjDCcTaXAcy5FAm2yNO6oo73RemZWTUogmEL13knruU6k3vh8D8tspHci
	 hxFTYK8FiV7mW+HYRi6asE0R0ppEHGByNX2k96scGhSVTuS4az+G83pYgzRJyiR4z/XvG
	 R35iqhqUeBJhvtADcYKtyWquy1Hx3LYO/j17B8h06xzQ3OkbJPWvoghNsENueZrs8hA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797624432;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+IQkJbxJKVeiehYG2io9qLHwNWBgNDV216jk0VufML8=;
	b=QtSprWQYje064REW3us8c6qABk5NrL5gvY8tBA1bVocqjvVjR4klaghmRwiFcAc2k103
	 4FLuDzdbQaN7KF/OcomTcHA8USZri7sio42et9YbLEfAZdujV/3p6447qw1xYoT3K4ADv
	 MiL0UCm/aYoLlWDdhgHWfLf1oFaFoGrT8falsIdEFcAG8p8q/+U2bEzKqPbekoFMlTZRc
	 QsA3sQHVXper7ADLRrVxxuJU+kBl6bD6FIJyhol0W13UpXnixjTdfHN8ll/lorsa26oJR
	 1OlDwFmpOcNdwUpasB6IJO0CUaTRfwaW9wrt5b/shYWgYMLTMXoedcsc3+jBj9u7iKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lurafdLm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 599FE606A336;
	Fri, 18 Dec 2026 20:07:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lurafdLm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E6A5E1F000D9;
	Fri, 18 Dec 2026 20:07:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797624431;
	bh=+IQkJbxJKVeiehYG2io9qLHwNWBgNDV216jk0VufML8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lurafdLmossnZbv0y7nQA+agTCisYjYd0wLqxcVeR3FL758ll35pjJVZ0R7Ka8weA
	 b1k3GUko9awBpbyN5jmRyCK8mKpNYaDsLi/3GIn99enQP27VTu8yeNKyL/brzk084R
	 1cYx5ZqF34sbikT3IkAXu0VVmiGW0GM/kL+wBpQX7fDMD0+PwRfYXXqnSUZ3wwzl+z
	 tdpB7TiGNjFDPyncMk6oBNnZbq9fJqI11CC2o9x8e5iFyTJr6KOobhB8bKkSZdcFS1
	 9NaCaDeslYQo4OsC0n72aOAKFrg3XNJRfyYVClG2+hIPe6ISXiC04dslX9b9wEc7eu
	 v8DF/Pq9HY2DA==
Message-ID: <sashiko-outbox-278616@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 80/83] selftests/pipe: test the limits on the pipes
 of a user
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christian Brauner" <brauner@kernel.org>
Cc: "Linus Torvalds" <torvalds@linux-foundation.org>, "Jeff Layton" <jlayton@kernel.org>, "Chris
 Mason" <mason@kernel.org>, "Josef Bacik" <josef@toxicpanda.com>, "David
 Hildenbrand" <david@kernel.org>, linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org, "Alexander
 Viro" <viro@zeniv.linux.org.uk>, "Jan Kara" <jack@suse.cz>, virtualization@lists.linux.dev, bpf@vger.kernel.org, linux-mm@kvack.org, "Jens
 Axboe" <axboe@kernel.dk>, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261218-work-pipe-mutex-legible-spinlock-v1-80-363587629cf2@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
 <20261218-work-pipe-mutex-legible-spinlock-v1-80-363587629cf2@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 20:07:10 +0000

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [Medium] selftests/pipe: hardcoded PIPE_PAGES ignores fs.pipe-max-size
  clamping
- [Medium] selftests/pipe: child-side FIXTURE_TEARDOWN leaves global
  sysctls altered
- [Medium] selftests/pipe: predictable /tmp opens as root allow
  symlink/fchmod clobber
- [Low] selftests/pipe: hardcoded TEST_UID 54321 assumes zero existing
  host pipes
- [Low] selftests/pipe: missing fchmod() on self->in fails under
  restrictive umask
- [Low] selftests/pipe: FIXTURE_SETUP(limits) misses sysctl write and
  UID checks
- [Low] selftests/pipe: write_limit() and getpagesize() duplicate
  pipe_util.h
- [Low] selftests/pipe: FIXTURE_SETUP(limits) leaks /tmp files on
  assertion failure
--

commit f0c3786d38f93d6c1a1600f31b1216a0780c1f73
Author: Christian Brauner <brauner@kernel.org>

selftests/pipe: test the limits on the pipes of a user

This commit adds the pipe_user_limits selftest to verify that a task's
internal splice pipe is not charged against fs.pipe-user-pages-hard or
fs.pipe-user-pages-soft when splicing or calling sendfile() as an
unprivileged user.

> diff --git a/tools/testing/selftests/pipe/pipe_user_limits.c b/tools/test=
ing/selftests/pipe/pipe_user_limits.c
> new file mode 100644
> index 0000000000000..a05763e24f9b6
> --- /dev/null
> +++ b/tools/testing/selftests/pipe/pipe_user_limits.c
> @@ -0,0 +1,257 @@

[ ... ]

> +/* A user that has no pipes. */
> +#define TEST_UID	54321

[Severity: Low]
Can this fail spuriously if UID 54321 already holds open pipes on the host?

All three tests assume user->pipe_bufs starts at zero for TEST_UID, so any
existing pipe owned by UID 54321 causes pipe() to fail with ENFILE in the
hard-limit tests or breaks the F_GETPIPE_SZ assertions in soft_budget().
Selecting an unused UID at runtime or checking for a zero baseline would
avoid depending on an undocumented hardcoded UID.

> +#define FILE_SIZE	100
> +/* A pipe has 16 buffers, or 2 once its user is above the soft limit. */
> +#define PIPE_PAGES	16
> +#define PIPE_MIN_PAGES	2

[Severity: Medium]
Does hardcoding PIPE_PAGES to 16 break when fs.pipe-max-size clamps
unprivileged pipes below 16 pages?

In fs/pipe.c:__alloc_pipe_info(), unprivileged pipes are clamped to
pipe_max_size >> PAGE_SHIFT.  Because pipe_max_size defaults to 1 MiB
regardless of page size, a CONFIG_PAGE_SIZE_256KB kernel clamps default
pipes to 4 pages even with default sysctls (and the same happens on any
architecture if fs.pipe-max-size is lowered).

When pipes get fewer than 16 pages, hard_into_pipe() and soft_budget()
fail, while hard_into_pipe_twice() and hard_between_files() leave headroom
under the 16-page limit and can pass silently.  Deriving the effective
default pipe page count from fs.pipe-max-size (or an initial unprivileged
pipe's F_GETPIPE_SZ) and skipping if it cannot be distinguished from
PIPE_MIN_PAGES would avoid this.

[ ... ]

> +static int write_limit(const char *path, const char *val)
> +{
> +	ssize_t n;
> +	int fd;
> +
> +	fd =3D open(path, O_WRONLY);
> +	if (fd < 0)
> +		return -1;
> +	n =3D write(fd, val, strlen(val));
> +	close(fd);
> +	return n =3D=3D (ssize_t)strlen(val) ? 0 : -1;
> +}

[Severity: Low]
Could this test include pipe_util.h and reuse write_file() instead of
duplicating it as write_limit()?  The same header also provides page_size
initialized via sysconf(_SC_PAGESIZE), which soft_budget() could use in
place of getpagesize().

[ ... ]

> +FIXTURE_SETUP(limits)
> +{
> +	char data[FILE_SIZE];
> +	int fd;
> +
> +	if (geteuid())
> +		SKIP(return, "needs root");
> +	if (read_limit(HARD_LIMIT, self->hard, sizeof(self->hard)) ||
> +	    read_limit(SOFT_LIMIT, self->soft, sizeof(self->soft)))
> +		SKIP(return, "no pipe-user-pages limits");
> +	self->saved =3D true;

[Severity: Low]
Should FIXTURE_SETUP(limits) also check write access to the sysctls and
whether switching to TEST_UID works?

Both pipe-user-pages sysctls are mode 0644, so inside a container with
read-only /proc/sys or an unprivileged user namespace where geteuid() is 0,
read_limit() succeeds and the tests later fail on write_limit() with EACCES
or EROFS instead of skipping.  Similarly, if TEST_UID is unmapped or
setgroups is denied in a user namespace, as_user() exits with 100 and fails
the test instead of skipping.

> +
> +	snprintf(self->in, sizeof(self->in), "/tmp/pipe_user_limits.in.%d", get=
pid());
> +	snprintf(self->out, sizeof(self->out), "/tmp/pipe_user_limits.out.%d", =
getpid());
> +	memset(data, 'l', sizeof(data));
> +	fd =3D open(self->in, O_WRONLY | O_CREAT | O_TRUNC, 0644);
> +	ASSERT_GE(fd, 0);
> +	ASSERT_EQ(write(fd, data, sizeof(data)), sizeof(data));
> +	close(fd);
> +	fd =3D open(self->out, O_WRONLY | O_CREAT | O_TRUNC, 0666);
> +	ASSERT_GE(fd, 0);
> +	ASSERT_EQ(fchmod(fd, 0666), 0);
> +	close(fd);

[Severity: Medium]
Are these predictable /tmp opens as root safe against symlink attacks?

With upstream's default fs.protected_symlinks =3D 0, a local user can
pre-create /tmp/pipe_user_limits.out.<pid> as a symlink to a root-owned
file, causing root to truncate it and make it world-writable via
fchmod(fd, 0666).  Creating a private directory with mkdtemp() (as the
sibling pipe selftests do) and avoiding mode 0666, for example by
fchown()ing self->out to TEST_UID with mode 0600, would close this.

[Severity: Low]
Does self->in also need fchmod(fd, 0644) to work under a restrictive umask?

Under a umask like 0027 or 0077, open(self->in, ..., 0644) creates a
root-owned 0640 or 0600 file, so open(in, O_RDONLY) as TEST_UID fails with
EACCES in all three tests.

[Severity: Low]
Will the /tmp files leak if one of the ASSERT_* checks in
FIXTURE_SETUP(limits) fails?

kselftest_harness.h keeps no_teardown set until FIXTURE_SETUP returns, so a
failure on write(), the second open(), or fchmod() aborts without running
FIXTURE_TEARDOWN(limits), leaving self->in or self->out behind on disk.

> +}
> +
> +FIXTURE_TEARDOWN(limits)
> +{
> +	if (!self->saved)
> +		return;
> +	write_limit(HARD_LIMIT, self->hard);
> +	write_limit(SOFT_LIMIT, self->soft);
> +	unlink(self->in);
> +	unlink(self->out);
> +}

[Severity: Medium]
Should this use FIXTURE_TEARDOWN_PARENT(limits) so host-wide sysctls are
still restored if the test child dies from a signal?

With FIXTURE_TEARDOWN, teardown runs only inside the test child.  If the
child is killed by a signal after modifying the sysctls, the parent skips
teardown and leaves fs.pipe-user-pages-hard at 16 pages (causing host-wide
ENFILE for unprivileged users) or at 0 (disabling the limit), along with
the /tmp files.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-work-pipe-=
mutex-legible-spinlock-v1-0-363587629cf2@kernel.org?part=3D80
