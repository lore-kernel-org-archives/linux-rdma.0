Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797093414;
	b=TeCOh/p8VIfPD6JxVkWy1dguvy5Zm3XO5B9R7RLvXCehHZtbpEHaK1WGRILoU727jkV2
	 0YjmI8z/6ERFM76uWnE5SctBA77uixPuanwl1LPsvYpuI3ULmhqLuJ1HQbB/inRwmfvKJ
	 dLKpeeHGoxM2DpkAHsWnj2E57n1rS46EGMG6txYkNnEeFpwTOHSbm5yLTo7Rjld07QPex
	 2EwPq9u3QsZNd60UB6O4Ur+NLX38AwEOGBYdmSjdx0sYgGEp7YugFCjmYC8oUc4xnhCfp
	 zjsdCIHI4I6tA3ci3duDHRzizf4Wqsxn+WkwHOxJjeTZsw2SWpZz9fYtZz6VNEe6B5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797093414;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=GS6sM55xAg/SrSaZxFnNEKB3+6GOCjb9ViPwBn7e0Bw=;
	b=5oRwH9yCMPR7duyUBacPFtdrODZW3R5By01L2jnsOfn1ukcfWac56XF8jkUHHanziSY4
	 t9OtI/b+CsOZ2i0SNbmkOq1caaoskz7FzJz+nbEYFPug9b9kgEvHmqGbQOf5bbamDKqfa
	 elKueHvG1JnXQeNy3YN3cJexH7/ooUc/2lzi2eY4rgyYMMX+AGCU9HRUN3T3zyj+hFkNx
	 AadfH9oZPmdWuxH+u0QYIIkam5V7A66Xs2fr65mGpJT22PH44W+8X3fVBrq1ha4zMds9D
	 yI4X3vMUJkeK0Q1H/zlq9fSzy9dPD5Khyd4n1o0A/USiNyZfy9frtg4i+ASE6p5UQng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KCkVjss9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44CCC606A329;
	Sat, 12 Dec 2026 16:36:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KCkVjss9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C9021F00936;
	Sat, 12 Dec 2026 16:36:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797093414;
	bh=GS6sM55xAg/SrSaZxFnNEKB3+6GOCjb9ViPwBn7e0Bw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=KCkVjss9LK49v2OZrEFmfcOmEhXhhlLUvlIsyxgAgdn7t8rbZa8SaMu1MtafSZxIi
	 ib7wsn4E1fmYIeWB8ej4lZ9/hf3P/FSNFzLTthrgVr7KBY4jHhTZGRq0Nj0fefTJc3
	 am0H3W3384sq5KM9ruA+d6yHuoxGGDZUjk/4M7upyXdi3N2ZTVPU9BpiH3ZDYv7u0T
	 9WetnE8BTOfDxEetACPicM1glNyVMjxFum8LsW832clKJS1MEDaelsV1F9CNp0310+
	 ChpB24xCC/kdt2wFNufBXsHWl+yzAx3L/PaY5xuxMFUKtLY4mjoxrh0v2L1EjwYQb7
	 Osv1ASRhymktA==
Subject: Re: [PATCH net v4] net/rds: do not leave ic->i_cm_id pointing at a
 freed cm_id
From: netdev-bot+sashiko@kernel.org
To: piyus@iiitd.ac.in
Cc: jgg@ziepe.ca, leon@kernel.org, achender@kernel.org, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 linux-rdma@vger.kernel.org, netdev@vger.kernel.org, horms@kernel.org,
 rds-devel@oss.oracle.com, ssantosh@kernel.org, avinash.repaka@oracle.com,
 linux-kernel@vger.kernel.org, kapil@presceralabs.ai
Date: Sat, 12 Dec 2026 16:36:52 +0000
Message-ID: <179709341270.3148.1046200164678046956@kernel.org>
In-Reply-To: <20261208162436.291968-1-piyus@iiitd.ac.in>
References: <20261208162436.291968-1-piyus@iiitd.ac.in>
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

Critical: 0 · High: 1 (1) · Medium: 2 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The patch is tagged Fixes:/Cc: stable for the KASAN slab-use-
  after-free reached through rds_release -> rds_ib_flush_mrs ->…
- [Medium] The NULL test that this patch adds to rds_ib_post_reg_frmr()
  does not keep ib_post_send() off a NULL QP.
- [Medium] The patch builds a lockless publish/consume scheme for
  ic->i_cm_id: WRITE_ONCE() in rds_ib_conn_path_connect() (ib_cm.c:1005)…

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but the patch's
  clear-before-free scheme does nothing for two other unlocked readers…

--

net/rds: do not leave ic->i_cm_id pointing at a freed cm_id

This patch adds rdma_destroy_id_and_clear(), which clears the caller's
cm_id pointer under the id's handler_mutex before destroying it. RDS now
uses it wherever it destroys ic->i_cm_id. The FRMR paths take a single
READ_ONCE() snapshot of ic->i_cm_id, and rds_ib_post_reg_frmr() gains a
NULL test. The target is a KASAN slab-use-after-free reached through
rds_release()->rds_ib_flush_mrs().

> diff --git a/net/rds/ib_cm.c b/net/rds/ib_cm.c
> index 16bfeaaf3b974..8ed802aaa463b 100644
> --- a/net/rds/ib_cm.c
> +++ b/net/rds/ib_cm.c

[ ... ]

> @@ -990,24 +991,27 @@ int rds_ib_conn_path_connect(struct rds_conn_path *cp)
>  	else
>  #endif
>  		handler = rds_rdma_cm_event_handler;
> -	ic->i_cm_id = rdma_create_id(&init_net, handler, conn,
> -				     RDMA_PS_TCP, IB_QPT_RC);
> -	if (IS_ERR(ic->i_cm_id)) {
> -		ret = PTR_ERR(ic->i_cm_id);
> -		ic->i_cm_id = NULL;
> +	cm_id = rdma_create_id(&init_net, handler, conn,
> +			       RDMA_PS_TCP, IB_QPT_RC);
> +	if (IS_ERR(cm_id)) {
> +		ret = PTR_ERR(cm_id);
>  		rdsdebug("rdma_create_id() failed: %d\n", ret);
>  		goto out;
>  	}
> +	/* Publish only a valid cm_id: the FRMR paths in ib_rdma.c and
> +	 * ib_frmr.c read ic->i_cm_id without a lock and test it for NULL
> +	 * only, so they must never see an error pointer.
> +	 */
> +	WRITE_ONCE(ic->i_cm_id, cm_id);

[Severity: Medium]

The comment here says lockless readers consume ic->i_cm_id. Is
WRITE_ONCE() enough to publish the new cm_id to them?

__rdma_create_id() initializes the object: kzalloc zeroes ->qp, then a
series of plain stores follow. Only the IS_ERR() test sits between that
and this store, and WRITE_ONCE() gives no store-store ordering.

On arm64 or POWER, rds_ib_get_mr() running on another CPU could see the
new pointer before the zeroing of ->qp is visible:

    i_cm_id = ic ? READ_ONCE(ic->i_cm_id) : NULL;
    if (!i_cm_id || !i_cm_id->qp) {

It would then treat stale slab contents as a non-NULL qp. From there it
would continue into
rds_ib_reg_frmr()->rds_ib_map_frmr()->rds_ib_post_reg_frmr()->ib_post_send().
rds_ib_get_mr() is reachable from sendmsg/setsockopt without a
connection state check, so it can run while the connection is in
RDS_CONN_CONNECTING.

rds_ib_cm_handle_connect() uses the same unordered store.

Should these use smp_store_release() or rcu_assign_pointer(), paired
with an acquire or dependency-ordered load? This is speculative, because
a lot of code in __rdma_create_id() runs before the publish.

[ ... ]

> @@ -1178,7 +1181,16 @@ void rds_ib_conn_path_shutdown(struct rds_conn_path *cp)
>  		if (ic->i_recvs)
>  			rds_ib_recv_clear_ring(ic);
>  
> -		rdma_destroy_id(ic->i_cm_id);
> +		/* Clear the pointer before freeing what it points at, so a
> +		 * reader that loads it from here on sees NULL instead of a
> +		 * dangling pointer.  rds_ib_get_mr(), rds_ib_post_reg_frmr()
> +		 * and rds_ib_post_inv() read ic->i_cm_id without holding
> +		 * anything that excludes this teardown, so a reader that
> +		 * loaded it just before can still use it after the free.
> +		 * The CM event handler sees no change: for this id it runs
> +		 * entirely before the clear or not at all.
> +		 */
> +		rdma_destroy_id_and_clear(&ic->i_cm_id);

[Severity: High]

This is tagged Fixes: and Cc: stable for the KASAN report in
rds_ib_unreg_frmr(). Does it close the use-after-free, or only make the
window smaller?

rds_ib_get_mr(), rds_ib_post_reg_frmr() and rds_ib_post_inv() each take
a READ_ONCE() snapshot and then dereference ->qp. None of them takes
id_priv->handler_mutex or anything else that this teardown takes.

A reader that loads a non-NULL pointer and is then preempted can still
dereference the cm_id after _destroy_id() has freed id_priv. Both paths
are preemptible: the flush path runs under pool->flush_lock (a mutex),
and the get_mr path runs from sendmsg/setsockopt.

The KASAN read was at offset 0x10. That is ->qp, the field these readers
still load from the snapshot.

The QP lifetime also looks uncovered. Earlier in this same function:

    if (ic->i_cm_id->qp)
        rdma_destroy_qp(ic->i_cm_id);

and rdma_destroy_qp() does:

    mutex_lock(&id_priv->qp_mutex);
    ib_destroy_qp(id_priv->id.qp);
    id_priv->id.qp = NULL;
    mutex_unlock(&id_priv->qp_mutex);

This happens well before ic->i_cm_id is cleared, under a mutex the RDS
readers never take.

rds_ib_post_reg_frmr() can still run after
rds_ib_conn_path_shutdown_check_wait() has passed. RDS_IN_XMIT does not
cover __rds_rdma_map(), and the reader only adjusts i_fastreg_wrs and
i_fastreg_inuse_count after check_wait has sampled them.

Can such a reader pass the new !i_cm_id->qp test and then call
ib_post_send() on a freed QP?

The changelog acknowledges the first race. However, the kernel-doc for
the new exported rdma_destroy_id_and_clear() says:

    Code that reads *idp without a lock sees NULL from then
    on rather than a pointer to freed memory.

That only holds for loads made after the clear.

Does the stable fix need real exclusion between the FRMR paths and
teardown? That could be a lock, or an SRCU-style grace period before the
QP and the cm_id are freed.

>  
>  		/*
>  		 * Move connection back to the nodev list.
> @@ -1186,7 +1198,6 @@ void rds_ib_conn_path_shutdown(struct rds_conn_path *cp)
>  		if (ic->rds_ibdev)
>  			rds_ib_remove_conn(ic->rds_ibdev, conn);
>  
> -		ic->i_cm_id = NULL;
>  		ic->i_pd = NULL;
>  		ic->i_send_cq = NULL;
>  		ic->i_recv_cq = NULL;

[Severity: High]

This is a pre-existing issue, not one introduced by this patch. The
clear-before-free scheme doesn't help two other unlocked readers of
ic->i_cm_id, and the new comment above doesn't list them.

rds_ib_conn_info_visitor() in net/rds/ib.c runs from
getsockopt(RDS_INFO_IB_CONNECTIONS) through rds_for_each_conn_info(),
which only holds rcu_read_lock():

    if (rds_conn_state(conn) == RDS_CONN_UP) {
        struct rds_ib_device *rds_ibdev;

        rdma_read_gids(ic->i_cm_id, (union ib_gid *)&iinfo->src_gid,
                       (union ib_gid *)&iinfo->dst_gid);

        rds_ibdev = ic->rds_ibdev;
        ...
        iinfo->max_send_sge = rds_ibdev->max_sge;

rds6_ib_conn_info_visitor() has the same pattern.

rds_conn_shutdown() can move the path out of RDS_CONN_UP right after
that check and then run rds_ib_conn_path_shutdown(). There,
rdma_destroy_id_and_clear() frees the cm_id and sets ic->i_cm_id to
NULL, and rds_ib_remove_conn() sets ic->rds_ibdev to NULL. No
synchronize_rcu() runs before either of these.

Can the visitor then pass NULL or a freed cm_id to rdma_read_gids(), and
dereference a NULL rds_ibdev? rds_info_getsockopt() has no capability
check, so any local user can reach this.

Should these visitors be covered too, or at least named in the comment?

> diff --git a/net/rds/ib_frmr.c b/net/rds/ib_frmr.c
> index 8397aa4a17ac8..358916c07c9c7 100644
> --- a/net/rds/ib_frmr.c
> +++ b/net/rds/ib_frmr.c

[ ... ]

> @@ -164,7 +165,22 @@ static int rds_ib_post_reg_frmr(struct rds_ib_mr *ibmr)
>  			IB_ACCESS_REMOTE_WRITE;
>  	reg_wr.wr.send_flags = IB_SEND_SIGNALED;
>  
> -	ret = ib_post_send(ibmr->ic->i_cm_id->qp, &reg_wr.wr, NULL);

[ ... ]

> +	i_cm_id = READ_ONCE(ibmr->ic->i_cm_id);
> +	if (!i_cm_id || !i_cm_id->qp) {
> +		rds_transition_frwr_state(ibmr, FRMR_IS_INUSE, FRMR_IS_STALE);
> +		ret = -ENODEV;
> +		goto out_inc;
> +	}
> +
> +	ret = ib_post_send(i_cm_id->qp, &reg_wr.wr, NULL);

[Severity: Medium]

i_cm_id->qp is loaded once for the test and again for ib_post_send().

rds_ib_conn_path_shutdown() calls rdma_destroy_qp() while ic->i_cm_id is
still published. rdma_destroy_qp() frees the QP and then sets id->qp to
NULL under qp_mutex, which this path doesn't hold.

Can the test pass and the reload then return NULL, so that
ib_post_send() dereferences qp->device? The reload could also return the
freed QP.

rds_ib_post_inv() has the same check and reload, with the i_fastreg_wrs
spin loop in between:

    if (!i_cm_id || !i_cm_id->qp || !frmr->mr)
        goto out;
    ...
    ret = ib_post_send(i_cm_id->qp, s_wr, NULL);

The rds_ib_get_mr() change snapshots ic->i_cm_id because "the teardown
can clear ic->i_cm_id between two loads of it". Yet ->qp, which the same
teardown clears earlier, is still loaded twice in both functions.

Before this patch the post had no check at all, so this isn't a new
crash. Still, the new test doesn't keep ib_post_send() away from a NULL
QP, which is what the changelog's "rds_ib_post_reg_frmr() gets the NULL
test" suggests.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261208162436.291968-1-piyus%40iiitd.ac.in
