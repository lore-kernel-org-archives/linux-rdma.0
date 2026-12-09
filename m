Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796856480;
	b=5IIJwXGiT/hxst5SWmCl6o9smLfpzm77tdl5iaBASVAIGJKRSWI/6Av4vKKUBkvizpT1
	 36Zz2g0JRUNweSDjXvqtQgb2wEUPWqIhpVE1Bth4X4ioa2HeSzRWgqGWW6bCI+kp/DByv
	 M6jSkyn4+yy+n0AdEOHrPGlGN1LKi3i/8bOqPkVZIO8nKnctHRXyFjp9/LkXyI+C+1xPJ
	 gtCXzJs2aXZEQbcadSd9lcmSZ9E0f3L17kP+kOq9AYi4xglN71CcZWTfHHD02PBnLeQNw
	 PtyTSKBOoN4rBsTXXXDKmKq7dJlks6hxqUVE8IcjimvNvwR9EPp4kjHQ1aDwSzzHGaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796856480;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=0zU/DuosZb3G6fXRTiBNgFD/hEgn69qwx/+hdXKLo/A=;
	b=XH+2XwBbO0QNAc9zvjbquivEiHEjPquRN5F7Gea0aJLU9V3UHld1dF5e2jMXdKo2FUJl
	 aUCJlqzMH/e8UidTNxWXYQ8hFwt2KRPfm/2J+nhgU8tahYFg0RGTrL6eE1yqRGHxb9Mx1
	 8KFCv+7WlNTMv9GRudjX9zBd05UPp1xC+MCckDcUtDKJgUtqGRGeXsFxwaL2hrZaMkx/o
	 XyEXhmhxr5KjOXwLR3pJ85J5ps8YDW8Lq24RrILNm8bb/RHzPMjyyf9TxXAb6y2KYfBuA
	 17b5CpLfg8PNpw+I3uele4l3N3C1/OY6WX31bunwDPjRKErTcjm+B6XDa/tDsl6dWFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PYwfFWzR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2605B606A325;
	Wed,  9 Dec 2026 22:48:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PYwfFWzR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8778D1F0092B;
	Wed,  9 Dec 2026 22:47:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796856480;
	bh=0zU/DuosZb3G6fXRTiBNgFD/hEgn69qwx/+hdXKLo/A=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=PYwfFWzR696DdElZhRmmMfCL6y1is5mSnGbsSZANXSEWlepHzxXBtFbwp7I8ZHyU7
	 ldns0pqm2MRwSTJ/l5ysXW4FfjNoCmkRD53ba3+WIy4TeEK4+diSza01oss07pR9GV
	 cC7YEcVYcNK3giuUyC32GpSvB7YzRjvOzzwDV5Kg4TXkPlDWqHXrsNfVL8P6sox9jp
	 eDQUNbWK+vbR64uKfdSyawtzRDv1Dd/yHWukgcsv6qg0dw+FrDQaWaev5t/pM23VHt
	 DD5k5zXtsNn5qFFG/5240Hs1iOhaVhJ7EJ1+P3xxUebbz4nwNibpfvV799T0BNxUAI
	 7tG9OMBMxoocA==
From: Christian Brauner <brauner@kernel.org>
Date: Wed, 09 Dec 2026 23:47:28 +0100
Subject: [PATCH 1/6] net: don't linger when no task waits for the close
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-work-net-linger-v1-1-d45eef1440b2@kernel.org>
References: <20261209-work-net-linger-v1-0-d45eef1440b2@kernel.org>
In-Reply-To: <20261209-work-net-linger-v1-0-d45eef1440b2@kernel.org>
To: Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Jakub Kicinski <kuba@kernel.org>, Simon Horman <horms@kernel.org>
Cc: linux-fsdevel@vger.kernel.org, Chris Mason <mason@kernel.org>, 
 Kuniyuki Iwashima <kuniyu@google.com>, 
 "David S. Miller" <davem@davemloft.net>, Al Viro <viro@zeniv.linux.org.uk>, 
 netdev@vger.kernel.org, linux-bluetooth@vger.kernel.org, 
 linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org, 
 virtualization@lists.linux.dev, kvm@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=3517; i=brauner@kernel.org;
 h=from:subject:message-id; bh=dtWEtFTtfaO9CrXgHMOLBsAW0bJVx2vTAEkwUiyR0/M=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrGdqNygIgdCUvG2F8T+YHTLuv3NO3fGs9jPFpH
 3k6o24wnS2JAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxnajQAKCRCOsFbVPuyx
 LQ8cEACMlcsAyI+nLJnqET1xAL7l9Aj1B5xq7SFWxEi0jZz9e5RyjQ51pdv33cl2TOzBkGawF4F
 eD4zaQ2xfCYn16HAVXAqpJmvaHGBZwOH0qdyeHfXrwmqUe7s+k1G3t3jmusMuDxpyX/L5PeH05t
 7vSpBvDdvV3QdJKqKGpjXbqUG9bwVoH+ruiUHx4OEsYucmcAd8pT/VE6x9JyQ+pydyoHUllkmxZ
 GrceJtPGMSZUQ7f+mMtsdH8URm33riEtz2SBgw5CIXpsBqH2ZrEmF6IV5D/DiOloIrUxqhyuDWn
 V4EAiBG6bBgnGxZQigOKktTZIuyh/MkkGMHMhsXqVzWuH/UFp5RLkb0KVaJXQHOKtD+SlVMeYOp
 HuQbCTFtmscmE0LZJOAGfSRdWTriQ4/H/i7hl/hD/6QvKgUqJrXPTrNtovoxr8UJTVGHJzZw7q2
 rzN7CGQfdnF/qHd1KOYhVTi1KmblVUi+kJNfweLV0YR4l+qgUDalgUgW6WF2C8cUjaDjXpngYuL
 By/AClfYyYvtmBoH7aC87BpuXrqg8R1TnyjqZJ6F8vnGqvFqZ9BrXJlxPoPbM+xejvSubVvCirb
 DNdYA4TlORIhH6ffq9hHibPFcjxHjYyUKZdgGO4UxuGOg7oLTETjcyrKpli2E0w9hm9SHTkwUPI
 ehmqM3lVvUazmkg==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

With SO_LINGER a close waits for the peer on behalf of the task that
closes the socket. inet_release() skips that for an exiting task as
nobody waits for the outcome.

The last reference to a socket can also be dropped by a kernel thread,
e.g., when the AF_UNIX garbage collector purges a cycle of SCM_RIGHTS
references. fput() can't use task work then and the file is released by
the delayed_fput() work. That kworker isn't exiting so it lingers:

  wait_woken
  sk_stream_wait_close
  __tcp_close
  tcp_close
  inet_release
  __sock_release
  sock_close
  __fput
  delayed_fput
  process_one_work

There is one such work for the whole system and no signal can end the
wait. So an unprivileged user can set SO_LINGER on a TCP socket whose
peer doesn't read the queued data and leave it in such a cycle. The
files that are left to that work from then on aren't released until the
linger time that the user picked is over.

Add sock_close_has_waiter() so that there's one place that knows whether
a task waits for a close. __fput_deferred() uses task work unless it is
called from an interrupt, a kernel thread or a task that is too far
into its exit. Those files are left to the delayed_fput() work. So
testing PF_KTHREAD in addition to PF_EXITING covers that work and the
kernel threads that release a socket directly. io_uring workers aren't
kernel threads and linger as before.

The close then behaves as if SO_LINGER wasn't set. It returns right away
and the queued data is still sent. A linger time of zero still aborts
the connection as the protocols decide that from the socket flags.

The trace is from an unmodified kernel where an unprivileged user did
just that. The selftest added later in this series does the same. It
fails without this patch and passes with it.

Fixes: 4a9d4b024a31 ("switch fput to task_work_add")
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 include/net/sock.h | 10 ++++++++++
 net/ipv4/af_inet.c |  7 +++----
 2 files changed, 13 insertions(+), 4 deletions(-)

diff --git a/include/net/sock.h b/include/net/sock.h
index de23cdc89477..be0e1943246d 100644
--- a/include/net/sock.h
+++ b/include/net/sock.h
@@ -2780,6 +2780,16 @@ static inline int sock_intr_errno(long timeo)
 	return timeo == MAX_SCHEDULE_TIMEOUT ? -ERESTARTSYS : -EINTR;
 }
 
+/*
+ * A close may wait for the peer on behalf of the task that closes the
+ * socket, e.g. for SO_LINGER. Nobody waits for the close when it comes
+ * from a kernel thread or from an exiting task.
+ */
+static inline bool sock_close_has_waiter(void)
+{
+	return !(current->flags & (PF_KTHREAD | PF_EXITING));
+}
+
 struct sock_skb_cb {
 	u32 dropcount;
 };
diff --git a/net/ipv4/af_inet.c b/net/ipv4/af_inet.c
index 5d03a9149b40..12aefb87d37f 100644
--- a/net/ipv4/af_inet.c
+++ b/net/ipv4/af_inet.c
@@ -433,12 +433,11 @@ int inet_release(struct socket *sock)
 		 * is complete.  Otherwise we return immediately. The
 		 * actually closing is done the same either way.
 		 *
-		 * If the close is due to the process exiting, we never
-		 * linger..
+		 * If the close is due to the process exiting or if it
+		 * comes from a kernel thread, we never linger.
 		 */
 		timeout = 0;
-		if (sock_flag(sk, SOCK_LINGER) &&
-		    !(current->flags & PF_EXITING))
+		if (sock_flag(sk, SOCK_LINGER) && sock_close_has_waiter())
 			timeout = sk->sk_lingertime;
 		sk->sk_prot->close(sk, timeout);
 		sock->sk = NULL;

-- 
2.53.0

