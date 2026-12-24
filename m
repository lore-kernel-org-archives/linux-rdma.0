Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798077899;
	b=5Uk8JR2F1XfHH5Dh0bkLeR1rQdiUOuc8tQX4etUu9b777/2IxzQ8kEhoBc2ZPmM8Pk7j
	 8/RwmaYZAhZ7tFehBry9tBMotGl/5lcRk2UAaEBLOvx1oXhKA0BRzlMNNo6g90ADBj/Vx
	 v1magzFgMYjPlM2F1tiqMHu7ADG5ydSGTJYfcCjE4OMhXAk1FJSQIQM2GWZzFJFK+ZEZm
	 au5H7xa7CdcCdWAtDt0VBz0BqLWPR81c7idfLWlAp+ojO7e2jL0u5csrFQ5Q7kla7Ustt
	 4X4yW7oHeyqEgmtF3f3HEBRVDzD7hV87IoAPdxmqb+SxwWPLXd1LaE36Ut1vQ78hOMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798077899;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=/1TjKV8DdoBOFkSUhis75LMGdG3lTWhaWMtLSeZby3A=;
	b=P7jqr4PitfRo6S0Hk2Ii0yg1YKq0W64wGcRPKnkVxgtNJz5t6QqPQ07I3De0pC+BvraA
	 D7dqei3TQ02Az3UyF+bPoGrLyrYmYiPojt7OrSnnTni1+IsMsHx836jQGoJJ1EJEcu7oF
	 lLjeV3RJ7X7mW/uPbeRUW0xEPVtODN0iWHCMOt72vrP3/CczGJLKjk5EctH4Kuaie60s1
	 2QioNYYeGf1IEs+Hf+G5dC+0l+/nB/kZTC6qrhYEiF0uQBomElvoQPhPtYopyR7at4MwQ
	 E4QXTQrYLtf0uJF1gtWI4fN/Ei+R09yTP7l6TMXebe4S4DU9Un3yyyKF+04Qw3tesfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eLBVRyCv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F800606A339;
	Thu, 24 Dec 2026 02:04:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eLBVRyCv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 224C61F000DE;
	Thu, 24 Dec 2026 02:04:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798077898;
	bh=/1TjKV8DdoBOFkSUhis75LMGdG3lTWhaWMtLSeZby3A=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=eLBVRyCvOQSOLCTXQeqHG3XbJIMxTfN6h6s5YG1OI4FRk+TcCEt6eHVZRv/m0tm2P
	 4FvSTNqCENMbavxsoPCJ/yIjNHHV8tHQKJDptjcYAXhV1q7YxMHTSVy2Vz/IoU5dHz
	 /a4I7M/hVVFwPYpRtE8ux4prJWEjgLwr6ueYvp+75TnYUbxIIfMEGE2xxHWzLYjsMi
	 yXy8uSxHYeyOp+nBJO1ORAqnq30+Sj5mDFikTRwx7xo4LKbkqTOBzZsdKmGyVFwrSF
	 I1FbkzEGxiARjyvMVVy8o0qN9/RPpakGcVYiFumR0TP803Ze+PszJPWbk0lW8C2XnU
	 kzcxXpeaxw4rw==
Subject: Re: [PATCH] RDS: IB: add smp_mb() before waitqueue_active() in
 rds_ib_flush_mr_pool()
From: netdev-bot+sashiko@kernel.org
To: wangyang25@otcaix.iscas.ac.cn
Cc: achender@kernel.org, linux-rdma@vger.kernel.org, rds-devel@oss.oracle.com,
 netdev@vger.kernel.org, kuba@kernel.org
Date: Thu, 24 Dec 2026 02:04:57 +0000
Message-ID: <179807789772.179043.4414281378193436804@kernel.org>
In-Reply-To: <179782946960.3834726.17565211227001155962@otcaix.iscas.ac.cn>
References: <179782946960.3834726.17565211227001155962@otcaix.iscas.ac.cn>
X-sashiko-severity: High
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 0 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The patch does not fix the missed wakeup it claims to fix in
  rds_ib_flush_mr_pool() (net/rds/ib_rdma.c).
- [Low] The commit claims to fix a missed wakeup on a
  TASK_UNINTERRUPTIBLE sleep in rds_ib_flush_mr_pool()…
- [Low] The new barrier in rds_ib_flush_mr_pool() (net/rds/ib_rdma.c,
  line 428) is a bare smp_mb() with no comment saying what it orders or…

--

RDS: IB: add smp_mb() before waitqueue_active() in rds_ib_flush_mr_pool()

This commit adds an smp_mb() between mutex_unlock(&pool->flush_lock) and
waitqueue_active(&pool->flush_wait) in rds_ib_flush_mr_pool(). The aim is
to close a missed wakeup. The changelog gives herd7 litmus results for
AArch64 and RISC-V as verification.

> Affected Location:
> - Repository: `https://github.com/torvalds/linux` (`linux-v7.3-rc7`)
> - File: `net/rds/ib_rdma.c:428`

[ ... ]

> Analysis:
> missed-wakeup defect in `net/rds/ib_rdma.c:422-429` (`rds_ib_flush_mr_pool`).

[Severity: Low]
The changelog describes a missed wakeup on a TASK_UNINTERRUPTIBLE sleep.
It does not mention any observed symptom, such as a hung task warning or a
task stuck in D state, and it has no reproducer.

There is also no Fixes: tag. git blame points to 6fa70da6081b ("rds:
recycle FMRs through lockless lists") for the waitqueue logic, and to
1bc144b62524 for the llist_empty() wait condition.

The only evidence given is the herd7 result. That model has a waiter that
reads flush_lock after queueing itself, and the code has no such waiter
(see below).

The changelog also doesn't follow the usual kernel style. It uses markdown
code fences, a GitHub URL and a linux-v7.3-rc7 tree reference.

> diff --git a/net/rds/ib_rdma.c b/net/rds/ib_rdma.c
> index db7e92e7bd29f..bb44002841c96 100644
> --- a/net/rds/ib_rdma.c
> +++ b/net/rds/ib_rdma.c
> @@ -425,6 +425,7 @@ int rds_ib_flush_mr_pool(struct rds_ib_mr_pool *pool,
>  
>  out:
>  	mutex_unlock(&pool->flush_lock);
> +	smp_mb();
        ^^^^^^^^^

[Severity: High]
Does this barrier pair with anything on the waiter side?

In the ibmr_ret path of rds_ib_flush_mr_pool(), the waiter touches
flush_lock only in the failed mutex_trylock(), and that happens before
prepare_to_wait(). After it queues itself, the only thing it re-checks is
clean_list:

	while (!mutex_trylock(&pool->flush_lock)) {
		ibmr = rds_ib_reuse_mr(pool);
		...
		prepare_to_wait(&pool->flush_wait, &wait,
				TASK_UNINTERRUPTIBLE);
		if (llist_empty(&pool->clean_list))
			schedule();

So the new smp_mb() orders the mutex release before the waitqueue_active()
load, but the waiter never reads the mutex again after queueing.

The waitqueue_active() comment in include/linux/wait.h requires the
waker's @cond to be the same condition the waiter checks after
prepare_to_wait().

The flusher does change the waiter's condition in one place, through
llist_add_batch() on pool->clean_list. That is a try_cmpxchg() loop, which
is fully ordered on success. So that store was already ordered before
waitqueue_active() without this patch.

Can the missed wakeup still happen even under sequential consistency?
Several exits release flush_lock without adding anything to clean_list:

- the rds_ib_reuse_mr() hit that does goto out
- the list_empty(&unmap_list) case
- rds_ib_unreg_frmr() freeing every entry
- the single-entry case, where the only node goes to *ibmr_ret and
  clean_nodes becomes NULL

With one of those exits, the following order needs no reordering at all:

Task A                                 Task B (holds flush_lock)
rds_ib_try_reuse_ibmr()
  rds_ib_flush_mr_pool(pool, 0, &ibmr)
    mutex_trylock() fails
    rds_ib_reuse_mr() returns NULL
                                       mutex_unlock(&pool->flush_lock);
                                       smp_mb();
                                       waitqueue_active() returns false
    prepare_to_wait()
    llist_empty(&pool->clean_list)
    schedule()

Task A then stays in TASK_UNINTERRUPTIBLE until some unrelated later flush
calls wake_up().

This window predates the patch (6fa70da6081b and 1bc144b62524). But the
patch exists to close this missed wakeup, and it leaves it reachable.

Would a fix need to change the wait condition instead? One option is to
re-check whether flush_lock is free after prepare_to_wait(). Another is a
generation counter or flag that the flusher sets before calling wake_up().

>  	if (waitqueue_active(&pool->flush_wait))
>  		wake_up(&pool->flush_wait);

[Severity: Low]
This isn't a bug, but the bare smp_mb() has no comment saying what it
orders or which barrier it pairs with. checkpatch warns about that.

The open-coded smp_mb() followed by waitqueue_active() is what
wq_has_sleeper() provides. RDS already uses that helper elsewhere, for
example in release_in_xmit() in net/rds/send.c:

	if (wq_has_sleeper(&cp->cp_waitq))
		wake_up_all(&cp->cp_waitq);

If a barrier stays here, could it use wq_has_sleeper() with a comment
naming the paired barrier?

>  out_nolock:

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/179782946960.3834726.17565211227001155962%40otcaix.iscas.ac.cn
