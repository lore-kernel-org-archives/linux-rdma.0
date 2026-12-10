Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796944583;
	b=ELGZk7uNy57FzRZF96pd8WOTk4lsie/uuEHbeKrp7KdfhU3meOzxTZUWxo4tUgorgEyR
	 T1W/g5EbUdfy9sQiUy6JS/rc8EdWTeHjEc/M2T1ckkZqA9ZsSJ4tmAuQhq16eIcq5rF1i
	 uvt9Cj/ruiocEj2PDZArv3xch/nXiqQSptYAUCtDE/9N3sHnTiKO59ukB0zQA3ZpfihXh
	 Y2XGbIVxsPMiZmG8kqvliyM2sPDQ3ghdbsS07iHKl8a4lq/Vs+Yz7Xv3a3GuLHkFsTkJN
	 3tG89Ybfye/7ndd3BTSC8a8d9omS9YflVCuvMhfUoefHD1XzwgB4P/XdCbELZIgSgsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796944583;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=ZH8/Ginsv5ZQdPEtSUg6FVetFkSm/Y2bTb0X4O++1zE=;
	b=mZc3n0xuZh1yUWrjv8jnJD8++HNyHmNqKfHnHhG64FUMq8UqF3taZ8W8GhqHUPT8qN1s
	 qzfz1/+wgnE0Q8cUZDZKIz2air96nVCueOzkl5RChssH1O4xZ6NoaJcVuAy5+IxEQbzU3
	 54po3CzYGKSH1mhyowbcbCkgikbJs8VCQOu8aXeP6KRKUagAMEbabHvYhm3HUL7QAz92v
	 C/SxoetqkWf3bom/odzzw2Pyl3G1hDx4Ej4dBdw3BwoIpHzXx5JzGHAw3HvzJfgOcBHnI
	 DYOpLFU4jveGLC3CnVz1NgeXh0J2XNZv2FH1q9T9eurx99OB5LSAdCpIVjf5PaGGHhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dFBksanr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95C39606A338;
	Thu, 10 Dec 2026 23:16:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dFBksanr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E6EB1F00A12;
	Thu, 10 Dec 2026 23:16:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796944583;
	bh=ZH8/Ginsv5ZQdPEtSUg6FVetFkSm/Y2bTb0X4O++1zE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=dFBksanrVtnoYOY1KT17BH/O99VTXrtwpvj9Y/fAGCR7Hmi86S3mUvtHVmZ8mn5Ik
	 7N68UCmhXMlVeX94uEATVgwjYjTNbuMfUMN8KKcsGQdPYXaehgclIpuMWEyxtTMJKg
	 j5J6zRJq5qixoPY/Ca28CUE+VHm5cjkYZZbzXRxUaDPCrYIewf1Mo+FRfrqbwo35FQ
	 NN2x4r5NbV59Mzau7lKFjnJO3V2mJ80Ni3ynhxM+Qqqa9S0SdryEaK/KOuF7/P929k
	 L4NYIiXEU+9Plwee0fOSuDRh0NcXdk657QSWd5L6b20notHoaD/9pWNL4GHb7YHqcc
	 7UP4RXmQIAWwA==
Subject:
 Re: [PATCH 6/6] selftests: net: test who waits for a close with SO_LINGER
From: netdev-bot+sashiko@kernel.org
To: brauner@kernel.org
Cc: edumazet@kernel.org, pabeni@redhat.com, kuba@kernel.org, horms@kernel.org,
 linux-fsdevel@vger.kernel.org, mason@kernel.org, kuniyu@google.com,
 davem@davemloft.net, viro@zeniv.linux.org.uk, netdev@vger.kernel.org,
 linux-bluetooth@vger.kernel.org, linux-rdma@vger.kernel.org,
 linux-s390@vger.kernel.org, virtualization@lists.linux.dev,
 kvm@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Thu, 10 Dec 2026 23:16:21 +0000
Message-ID: <179694458160.3148.15982123836460128420@kernel.org>
In-Reply-To: <20261209-work-net-linger-v1-6-d45eef1440b2@kernel.org>
References: <20261209-work-net-linger-v1-6-d45eef1440b2@kernel.org>
X-sashiko-severity: Low
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The comment above kick_gc() in
  tools/testing/selftests/net/so_linger.c (line 92) says "Closing any…
- [Low] selftests: net: wait_exit() does not kill or reap child on
  timeout

--

selftests: net: test who waits for a close with SO_LINGER

This adds a selftest for TCP, MPTCP and SCTP sockets with SO_LINGER set
that have queued more data than the peer takes. It checks how close()
behaves for a kernel thread, a normal task, a signalled task and an
exiting task. To get a kernel thread to release the socket, the test
leaves it in an SCM_RIGHTS reference cycle that the AF_UNIX garbage
collector has to purge.

> diff --git a/tools/testing/selftests/net/so_linger.c b/tools/testing/selftests/net/so_linger.c
> new file mode 100644
> index 0000000000000..36f3dc1b35380
> --- /dev/null
> +++ b/tools/testing/selftests/net/so_linger.c

[ ... ]

> +/* Closing any AF_UNIX socket schedules the garbage collector. */
> +static void kick_gc(void)
> +{
> +	int fd = socket(AF_UNIX, SOCK_DGRAM, 0);
> +
> +	if (fd >= 0)
> +		close(fd);
> +}

[Severity: Low]
This isn't a bug, but is this comment accurate? unix_release_sock() ends
with unix_schedule_gc(NULL), and unix_schedule_gc() does not always queue
the work:

net/unix/garbage.c:unix_schedule_gc() {
	if (READ_ONCE(unix_graph_state) == UNIX_GRAPH_NOT_CYCLIC)
		return;
    ...
	if (!READ_ONCE(gc_in_progress))
		queue_work(system_dfl_wq, &unix_gc_work);
    ...
}

So a close queues the collector only when the inflight graph may hold a
cycle and no GC pass is already running.

The test still works. bury() has just added a self-referencing
SCM_RIGHTS edge, which makes the graph cyclic. Also, wait_released() and
drain() call kick_gc() in a polling loop, so a skipped kick is retried.

In tests that bury nothing (close_abort, close_waits_for_peer,
close_waits_for_signal), the kick_gc() calls from drain() do nothing,
because the graph is UNIX_GRAPH_NOT_CYCLIC.

Could the comment mention both conditions? Someone who reuses this helper
with a single kick and no retry loop could be misled by the current
wording.

[ ... ]

> @@ -0,0 +1,557 @@
> +// SPDX-License-Identifier: GPL-2.0
> +/*
> + * With SO_LINGER close() waits for the peer on behalf of the task that closes
> + * the socket. Test who waits for the close and who doesn't.
> + */
> +#define _GNU_SOURCE
> +#include <errno.h>
> +#include <fcntl.h>
> +#include <poll.h>
> +#include <sched.h>
> +#include <signal.h>
> +#include <stdbool.h>
> +#include <stdio.h>
> +#include <string.h>
> +#include <time.h>
> +#include <unistd.h>
> +#include <arpa/inet.h>
> +#include <netinet/in.h>
> +#include <sys/socket.h>
> +#include <sys/types.h>
> +#include <sys/wait.h>
> +
> +#include "kselftest_harness.h"
> +
> +#ifndef IPPROTO_MPTCP
> +#define IPPROTO_MPTCP 262
> +#endif
> +
> +#define LINGER_LONG	60		/* seconds, longer than any test runs */
> +#define LINGER_SHORT	1		/* seconds */
> +#define PEER_RCVBUF	4096
> +#define SENDER_SNDBUF	131072
> +#define CHUNK		1024
> +#define WAIT_MS		10000
> +#define POLL_MS		50
> +#define SLACK_MS	100
> +#define MAX_BURIED	2
> +
> +FIXTURE(so_linger)
> +{
> +	int cfd;	/* queued data that the peer hasn't taken yet */
> +	int sfd;	/* the peer */
> +	long queued;
> +};
> +
> +FIXTURE_VARIANT(so_linger)
> +{
> +	int family;
> +	int protocol;
> +};
> +
> +FIXTURE_VARIANT_ADD(so_linger, tcp)
> +{
> +	.family = AF_INET,
> +	.protocol = IPPROTO_TCP,
> +};
> +
> +FIXTURE_VARIANT_ADD(so_linger, tcp6)
> +{
> +	.family = AF_INET6,
> +	.protocol = IPPROTO_TCP,
> +};
> +
> +FIXTURE_VARIANT_ADD(so_linger, mptcp)
> +{
> +	.family = AF_INET,
> +	.protocol = IPPROTO_MPTCP,
> +};
> +
> +FIXTURE_VARIANT_ADD(so_linger, sctp)
> +{
> +	.family = AF_INET,
> +	.protocol = IPPROTO_SCTP,
> +};
> +
> +static long elapsed_ms(const struct timespec *since)
> +{
> +	struct timespec now;
> +
> +	clock_gettime(CLOCK_MONOTONIC, &now);
> +	return (now.tv_sec - since->tv_sec) * 1000 +
> +	       (now.tv_nsec - since->tv_nsec) / 1000000;
> +}
> +
> +static int set_linger(int fd, int secs)
> +{
> +	struct linger ling = { .l_onoff = 1, .l_linger = secs };
> +
> +	return setsockopt(fd, SOL_SOCKET, SO_LINGER, &ling, sizeof(ling));
> +}
> +
> +/* Closing any AF_UNIX socket schedules the garbage collector. */
> +static void kick_gc(void)
> +{
> +	int fd = socket(AF_UNIX, SOCK_DGRAM, 0);
> +
> +	if (fd >= 0)
> +		close(fd);
> +}
> +
> +/*
> + * Queue @fds together with the receiving socket on that socket's own receive
> + * queue and close them all. Only the AF_UNIX garbage collector can drop them
> + * now and it does that from a kernel thread. It drops the last descriptor
> + * first and a batch of deferred files is released in the reverse order. So
> + * the first descriptor is released first.
> + */
> +static int bury(const int *fds, int nr)
> +{
> +	union {
> +		char buf[CMSG_SPACE(sizeof(int) * (MAX_BURIED + 1))];
> +		struct cmsghdr align;
> +	} control = {};
> +	struct iovec iov = { .iov_base = "x", .iov_len = 1 };
> +	struct msghdr msg = {
> +		.msg_iov = &iov,
> +		.msg_iovlen = 1,
> +		.msg_control = control.buf,
> +		.msg_controllen = CMSG_SPACE(sizeof(int) * (nr + 1)),
> +	};
> +	struct cmsghdr *cmsg = CMSG_FIRSTHDR(&msg);
> +	int all[MAX_BURIED + 1], u[2], i;
> +	ssize_t ret;
> +
> +	if (nr > MAX_BURIED || socketpair(AF_UNIX, SOCK_DGRAM, 0, u))
> +		return -1;
> +
> +	memcpy(all, fds, sizeof(int) * nr);
> +	all[nr] = u[1];
> +	cmsg->cmsg_level = SOL_SOCKET;
> +	cmsg->cmsg_type = SCM_RIGHTS;
> +	cmsg->cmsg_len = CMSG_LEN(sizeof(int) * (nr + 1));
> +	memcpy(CMSG_DATA(cmsg), all, sizeof(int) * (nr + 1));
> +	ret = sendmsg(u[0], &msg, 0);
> +
> +	/*
> +	 * Close them before the socket pair. Otherwise the garbage collector
> +	 * could run in between and the last reference would be dropped here.
> +	 */
> +	if (ret == 1) {
> +		for (i = 0; i < nr; i++)
> +			close(fds[i]);
> +	}
> +	close(u[1]);
> +	close(u[0]);
> +	return ret == 1 ? 0 : -1;
> +}
> +
> +/* Wait until every writer of the pipe @fd is gone. */
> +static bool wait_released(int fd)
> +{
> +	struct pollfd pfd = { .fd = fd };
> +	struct timespec start;
> +
> +	clock_gettime(CLOCK_MONOTONIC, &start);
> +	while (elapsed_ms(&start) < WAIT_MS) {
> +		kick_gc();
> +		if (poll(&pfd, 1, POLL_MS) > 0 && (pfd.revents & POLLHUP))
> +			return true;
> +	}
> +	return false;
> +}
> +
> +/* Put the write end of a pipe into the ground, return the read end. */
> +static int bury_pipe(void)
> +{
> +	int p[2];
> +
> +	if (pipe(p))
> +		return -1;
> +	if (bury(&p[1], 1)) {
> +		close(p[0]);
> +		close(p[1]);
> +		return -1;
> +	}
> +	return p[0];
> +}
> +
> +/*
> + * Read at the peer until the connection ends. Return the number of bytes or
> + * a negative errno.
> + */
> +static long drain(int fd)
> +{
> +	struct pollfd pfd = { .fd = fd, .events = POLLIN };
> +	struct timespec start;
> +	char buf[CHUNK];
> +	long total = 0;
> +	ssize_t ret;
> +
> +	clock_gettime(CLOCK_MONOTONIC, &start);
> +	while (elapsed_ms(&start) < WAIT_MS) {
> +		if (poll(&pfd, 1, POLL_MS) <= 0) {
> +			kick_gc();
> +			continue;
> +		}
> +		ret = recv(fd, buf, sizeof(buf), MSG_DONTWAIT);
> +		if (ret > 0) {
> +			total += ret;
> +			continue;
> +		}
> +		if (!ret)
> +			return total;
> +		if (errno != EAGAIN && errno != EINTR)
> +			return -errno;
> +	}
> +	return -ETIMEDOUT;
> +}
> +
> +/* 'S' once the task sleeps, 'Z' once it is gone, 0 if it can't be told. */
> +static char task_state(pid_t pid)
> +{
> +	char path[64], buf[256], *p;
> +	ssize_t ret;
> +	int fd;
> +
> +	snprintf(path, sizeof(path), "/proc/%d/stat", pid);
> +	fd = open(path, O_RDONLY);
> +	if (fd < 0)
> +		return 0;
> +	ret = read(fd, buf, sizeof(buf) - 1);
> +	close(fd);
> +	if (ret <= 0)
> +		return 0;
> +	buf[ret] = '\0';
> +	p = strrchr(buf, ')');
> +	if (!p || p[1] != ' ')
> +		return 0;
> +	return p[2];
> +}
> +
> +/* Wait until @pid sleeps. False if it exits instead or never sleeps. */
> +static bool wait_sleeping(pid_t pid)
> +{
> +	const struct timespec ts = { .tv_nsec = 1000000 };
> +	struct timespec start;
> +	char state;
> +
> +	clock_gettime(CLOCK_MONOTONIC, &start);
> +	while (elapsed_ms(&start) < WAIT_MS) {
> +		state = task_state(pid);
> +		if (state == 'S')
> +			return true;
> +		if (state == 'Z' || !state)
> +			return false;
> +		nanosleep(&ts, NULL);
> +	}
> +	return false;
> +}
> +
> +/* Wait for @pid to exit. Return its exit code or -1. */
> +static int wait_exit(pid_t pid)
> +{
> +	const struct timespec ts = { .tv_nsec = 1000000 };
> +	struct timespec start;
> +	int status;
> +
> +	clock_gettime(CLOCK_MONOTONIC, &start);
> +	while (elapsed_ms(&start) < WAIT_MS) {
> +		if (waitpid(pid, &status, WNOHANG) == pid)
> +			return WIFEXITED(status) ? WEXITSTATUS(status) : -1;
> +		nanosleep(&ts, NULL);
> +	}
> +	return -1;
> +}
> +
> +static void nop_handler(int sig)
> +{
> +}
> +
> +/*
> + * Fork a child that closes the socket once it holds the last reference to
> + * it. The child spins until then so that it only ever sleeps in close(). It
> + * writes to @done once close() has returned.
> + */
> +static pid_t fork_closer(FIXTURE_DATA(so_linger) *self, int *done, bool catch)
> +{
> +	struct sigaction sa = { .sa_handler = nop_handler };
> +	int go[2], p[2];
> +	pid_t pid;
> +	char c;
> +
> +	if (pipe2(go, O_NONBLOCK))
> +		return -1;
> +	if (pipe(p)) {
> +		close(go[0]);
> +		close(go[1]);
> +		return -1;
> +	}
> +	pid = fork();
> +	if (pid < 0) {
> +		close(go[0]);
> +		close(go[1]);
> +		close(p[0]);
> +		close(p[1]);
> +		return -1;
> +	}
> +	if (!pid) {
> +		close(go[1]);
> +		close(p[0]);
> +		close(self->sfd);
> +		if (catch && sigaction(SIGUSR1, &sa, NULL))
> +			_exit(2);
> +		while (read(go[0], &c, 1) < 0)
> +			sched_yield();
> +		if (close(self->cfd))
> +			_exit(3);
> +		if (write(p[1], "x", 1) != 1)
> +			_exit(4);
> +		_exit(0);
> +	}
> +	close(go[0]);
> +	close(p[1]);
> +	close(self->cfd);
> +	self->cfd = -1;
> +	close(go[1]);
> +	*done = p[0];
> +	return pid;
> +}
> +
> +/* MPTCP and SCTP need seconds to get the data through the small window. */
> +static bool slow_transfer(int protocol)
> +{
> +	return protocol != IPPROTO_TCP;
> +}
> +
> +static bool pipe_readable(int fd, int timeout_ms)
> +{
> +	struct pollfd pfd = { .fd = fd, .events = POLLIN };
> +
> +	return poll(&pfd, 1, timeout_ms) > 0 && (pfd.revents & POLLIN);
> +}
> +
> +FIXTURE_SETUP(so_linger)
> +{
> +	struct sockaddr_storage ss = {};
> +	socklen_t alen, optlen = sizeof(int);
> +	int lfd, rcvbuf, val, flags;
> +	char buf[CHUNK] = {};
> +	ssize_t ret;
> +
> +	self->cfd = -1;
> +	self->sfd = -1;
> +
> +	lfd = socket(variant->family, SOCK_STREAM, variant->protocol);
> +	if (lfd < 0 && (errno == EPROTONOSUPPORT || errno == ESOCKTNOSUPPORT ||
> +			errno == ENOPROTOOPT || errno == EAFNOSUPPORT))
> +		SKIP(return, "no support for protocol %d", variant->protocol);
> +	ASSERT_LE(0, lfd);
> +
> +	/* The accepted socket inherits the small receive buffer. */
> +	val = PEER_RCVBUF;
> +	ASSERT_EQ(0, setsockopt(lfd, SOL_SOCKET, SO_RCVBUF, &val, sizeof(val)));
> +
> +	if (variant->family == AF_INET) {
> +		struct sockaddr_in *sin = (struct sockaddr_in *)&ss;
> +
> +		sin->sin_family = AF_INET;
> +		sin->sin_addr.s_addr = htonl(INADDR_LOOPBACK);
> +		alen = sizeof(*sin);
> +	} else {
> +		struct sockaddr_in6 *sin6 = (struct sockaddr_in6 *)&ss;
> +
> +		sin6->sin6_family = AF_INET6;
> +		sin6->sin6_addr = in6addr_loopback;
> +		alen = sizeof(*sin6);
> +	}
> +	ret = bind(lfd, (struct sockaddr *)&ss, alen);
> +	if (ret && errno == EADDRNOTAVAIL)
> +		SKIP(return, "no loopback address");
> +	ASSERT_EQ(0, ret);
> +	ASSERT_EQ(0, getsockname(lfd, (struct sockaddr *)&ss, &alen));
> +	ASSERT_EQ(0, listen(lfd, 1));
> +
> +	self->cfd = socket(variant->family, SOCK_STREAM, variant->protocol);
> +	ASSERT_LE(0, self->cfd);
> +	val = SENDER_SNDBUF;
> +	ASSERT_EQ(0, setsockopt(self->cfd, SOL_SOCKET, SO_SNDBUF, &val,
> +				sizeof(val)));
> +	ASSERT_EQ(0, connect(self->cfd, (struct sockaddr *)&ss, alen));
> +	self->sfd = accept(lfd, NULL, NULL);
> +	ASSERT_LE(0, self->sfd);
> +	close(lfd);
> +
> +	/* The peer doesn't read. Queue data until the sender would block. */
> +	flags = fcntl(self->cfd, F_GETFL);
> +	ASSERT_EQ(0, fcntl(self->cfd, F_SETFL, flags | O_NONBLOCK));
> +	for (;;) {
> +		ret = send(self->cfd, buf, sizeof(buf), 0);
> +		if (ret < 0)
> +			break;
> +		self->queued += ret;
> +	}
> +	ASSERT_EQ(EAGAIN, errno);
> +	ASSERT_EQ(0, fcntl(self->cfd, F_SETFL, flags));
> +
> +	/* More must be queued than the peer can take without reading. */
> +	ASSERT_EQ(0, getsockopt(self->sfd, SOL_SOCKET, SO_RCVBUF, &rcvbuf,
> +				&optlen));
> +	if (self->queued <= 4 * rcvbuf)
> +		SKIP(return, "can't queue enough data");
> +}
> +
> +FIXTURE_TEARDOWN(so_linger)
> +{
> +	/* Closing the peer ends any wait for it. */
> +	if (self->sfd >= 0)
> +		close(self->sfd);
> +	if (self->cfd >= 0)
> +		close(self->cfd);
> +}
> +
> +/* A kernel thread that drops the last reference doesn't wait for the peer. */
> +TEST_F(so_linger, kthread_close)
> +{
> +	int marker[2], fds[2], canary;
> +
> +	ASSERT_EQ(0, set_linger(self->cfd, LINGER_LONG));
> +
> +	/*
> +	 * The marker is released right before the socket. Once it is gone
> +	 * the socket is next in line or has been released already.
> +	 */
> +	ASSERT_EQ(0, pipe(marker));
> +	fds[0] = marker[1];
> +	fds[1] = self->cfd;
> +	ASSERT_EQ(0, bury(fds, 2));
> +	self->cfd = -1;
> +	ASSERT_TRUE(wait_released(marker[0])) {
> +		TH_LOG("the marker isn't released");
> +	}
> +	close(marker[0]);
> +
> +	/* Files that are dropped later must not wait for the socket. */
> +	canary = bury_pipe();
> +	ASSERT_LE(0, canary);
> +	EXPECT_TRUE(wait_released(canary)) {
> +		TH_LOG("a kernel thread lingers and holds up other files");
> +	}
> +	close(canary);
> +}
> +
> +/* The data that was queued still arrives when nobody waits for the close. */
> +TEST_F(so_linger, kthread_close_data)
> +{
> +	if (slow_transfer(variant->protocol))
> +		SKIP(return, "slow transfer");
> +
> +	ASSERT_EQ(0, set_linger(self->cfd, LINGER_LONG));
> +	ASSERT_EQ(0, bury(&self->cfd, 1));
> +	self->cfd = -1;
> +
> +	ASSERT_EQ(self->queued, drain(self->sfd));
> +}
> +
> +/* A linger time of zero aborts the connection, from a kernel thread too. */
> +TEST_F(so_linger, kthread_close_abort)
> +{
> +	ASSERT_EQ(0, set_linger(self->cfd, 0));
> +	ASSERT_EQ(0, bury(&self->cfd, 1));
> +	self->cfd = -1;
> +
> +	ASSERT_EQ(-ECONNRESET, drain(self->sfd));
> +}
> +
> +TEST_F(so_linger, close_abort)
> +{
> +	ASSERT_EQ(0, set_linger(self->cfd, 0));
> +	ASSERT_EQ(0, close(self->cfd));
> +	self->cfd = -1;
> +
> +	ASSERT_EQ(-ECONNRESET, drain(self->sfd));
> +}
> +
> +/* close() waits until the peer has taken the data. */
> +TEST_F(so_linger, close_waits_for_peer)
> +{
> +	pid_t pid;
> +	int done;
> +
> +	if (slow_transfer(variant->protocol))
> +		SKIP(return, "slow transfer");
> +
> +	ASSERT_EQ(0, set_linger(self->cfd, LINGER_LONG));
> +	pid = fork_closer(self, &done, false);
> +	ASSERT_LT(0, pid);
> +
> +	EXPECT_TRUE(wait_sleeping(pid));
> +	EXPECT_FALSE(pipe_readable(done, 0));
> +
> +	EXPECT_EQ(self->queued, drain(self->sfd));
> +	EXPECT_TRUE(pipe_readable(done, WAIT_MS));
> +	EXPECT_EQ(0, wait_exit(pid));
> +	close(done);
> +}
> +
> +/* close() gives up when the linger time is over. */
> +TEST_F(so_linger, close_waits_for_timeout)
> +{
> +	struct timespec start;
> +
> +	ASSERT_EQ(0, set_linger(self->cfd, LINGER_SHORT));
> +	clock_gettime(CLOCK_MONOTONIC, &start);
> +	ASSERT_EQ(0, close(self->cfd));
> +	self->cfd = -1;
> +
> +	/* The timeout is in jiffies and a tick can be long. */
> +	EXPECT_LE(LINGER_SHORT * 1000 - SLACK_MS, elapsed_ms(&start));
> +}
> +
> +/* A signal ends the wait. */
> +TEST_F(so_linger, close_waits_for_signal)
> +{
> +	pid_t pid;
> +	int done;
> +
> +	ASSERT_EQ(0, set_linger(self->cfd, LINGER_LONG));
> +	pid = fork_closer(self, &done, true);
> +	ASSERT_LT(0, pid);
> +
> +	EXPECT_TRUE(wait_sleeping(pid));
> +	EXPECT_FALSE(pipe_readable(done, 0));
> +
> +	EXPECT_EQ(0, kill(pid, SIGUSR1));
> +	EXPECT_TRUE(pipe_readable(done, WAIT_MS));
> +	EXPECT_EQ(0, wait_exit(pid));
> +	close(done);
> +}
> +
> +/* An exiting task doesn't wait. */
> +TEST_F(so_linger, exit_does_not_wait)
> +{
> +	int go[2];
> +	pid_t pid;
> +	char c;
> +
> +	ASSERT_EQ(0, set_linger(self->cfd, LINGER_LONG));
> +	ASSERT_EQ(0, pipe(go));
> +	pid = fork();
> +	ASSERT_LE(0, pid);
> +	if (!pid) {
> +		/* Exit once this is the last reference to the socket. */
> +		close(go[1]);
> +		close(self->sfd);
> +		if (read(go[0], &c, 1))
> +			_exit(1);
> +		_exit(0);
> +	}
> +	close(go[0]);
> +	close(self->cfd);
> +	self->cfd = -1;
> +	close(go[1]);
> +
> +	EXPECT_EQ(0, wait_exit(pid));
> +}
> +
> +TEST_HARNESS_MAIN
>

[Severity: Low]
If the child hasn't exited within WAIT_MS, wait_exit() returns -1
without signalling or reaping it. The callers in close_waits_for_peer,
close_waits_for_signal and exit_does_not_wait check the result with
EXPECT_EQ(), so the test records a failure and returns normally.

FIXTURE_TEARDOWN(so_linger) only closes self->sfd and self->cfd. It
doesn't know about the pid. __wait_for_test() in kselftest_harness.h
only sends SIGKILL to the test's process group when the harness
timeout fires, not when a test exits with KSFT_FAIL.

So on these failure paths the child is left running as an orphan. It
is still sleeping in close() or exit with LINGER_LONG set, and it can
outlive the test and the test binary.

These are the paths the test is meant to hit on a kernel that lingers
where it shouldn't. close_waits_for_signal can get there too. If
wait_sleeping() gives up early, SIGUSR1 may reach the nop handler
before the child is in close(). close() then sleeps for the full
linger time.

Closing self->sfd in teardown may end the wait for TCP, when unread
data makes the peer send a reset. But in close_waits_for_peer, drain()
has already emptied self->sfd. MPTCP and SCTP also tear down
asynchronously. Either way, nothing waits for the child to go away.

Could wait_exit() kill and reap the child when it times out? Or could
the fixture remember the pid, so that teardown can close self->sfd
first and then reap it? For exit_does_not_wait a SIGKILL probably
won't end the wait, since the child has already called _exit(). A
blocking waitpid() after closing the peer may be needed there.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261209-work-net-linger-v1-0-d45eef1440b2%40kernel.org
