Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798636953;
	b=nCIWiHPaqFka7e66xvglRtYLWv8du0tUH26IQx2JzpJgInuu1qE8F4DJMl9WHLRfrDlB
	 bC0p3ibxpvGO1SON/qEHuFPTJZHt4R9IgTebqSYNoALPdksXuPHK7ZMuCF8MBOHo9BFTA
	 Tkux05HnjmiM9dCzx7pbBiffOoQwNHshDutAWBCMDRCB/N7GM8UnPyVQ7mcvj4nFRjVEb
	 6/aCwLkdrh7aFl6Iezgfvq4fpB+YPxVp8i9CyZyM26APMNHu2T8FJoqICTxvEFlQuUD9a
	 KP8FpBXyyg+Wj0bsmfMxCbli0L45jLSCkEXlEUgNwPcsD+9QjaIzMfh5PobduDca1lA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798636953;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=raVdZGvNDgy9i72qTedcw4k8ltnAB2raL1rpHOEwu2k=;
	b=uPcUyU3h2j5xDhkbB+7C/ugCT+IS0KMPZAf83TgyEWD5kzftNJew4W8yw2PVz2sCoBY+
	 ebx2CjZbTbuKk2d38wUVgFjIFbxo9gtwQmPixyQB3UCRnKbBBQnMxqdepWjI45NHUTyev
	 dzzG0qh0QPjtrzq7tF5ML/OMj4O8K7J15Ahun0PJ3u4RPZ6S8OPtLZRjdbwcebJp+oLlx
	 6KdpUQq4704GWzeCMNw75xMf16AG6hVjH8fRyMbjiXWnX0C10lxS5CsDK0D315hpjHp2o
	 I760ei7zba+sWucMutETsli7nWk3FDn9JDSbd/qSs/zo9YO8/i6mQrEYhs3SfFdoFPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KIMrxIUW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31CDB606A31F
	for <linux-rdma@vger.kernel.org>; Wed, 30 Dec 2026 13:22:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KIMrxIUW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2AB5B1F000DA;
	Wed, 30 Dec 2026 13:22:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798636952;
	bh=raVdZGvNDgy9i72qTedcw4k8ltnAB2raL1rpHOEwu2k=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=KIMrxIUWRwBgzUnATGX5Jsvl8xkYp7bx2/lki8fsQwPZigmLnPTA8q1iN5lDx4256
	 OkqULHNA+SwO8SOAWYYZ1jwJ3X5Bn4qbVkP+dLuNC0XIjm40Wbqiam2MURt77MXgqU
	 O4I5RO/AwatHBsLnmVwzGoxx7D5iY9zoFNuGMGtg1x6uFWM31tekhTDvPRRec+4F+o
	 MtX2ahMROZzoGm7dnldikGr1urtcvxXQA7hQwyrRTe1gDeoqSIXsSHeN+/jnK0UOnp
	 uM0rC2pvMmk19gUbpL2XDg/mKmWYVgwMxQpvBEyquW8yp/T6GQyWCblCYrdM2gjTXV
	 votuOuPNcntQQ==
Date: Wed, 30 Dec 2026 15:22:28 +0200
From: Leon Romanovsky <leon@kernel.org>
To: Shawn Shao <shawnq1@163.com>
Cc: Abhijit Gangurde <abhijit.gangurde@amd.com>,
	Allen Hubbe <allen.hubbe@amd.com>, Jason Gunthorpe <jgg@ziepe.ca>,
	linux-rdma@vger.kernel.org
Subject: Re: [PATCH] RDMA/ionic: Reject polling of user CQs
Message-ID: <20261230132228.GK20225@unreal>
References: <20261229113145.3637415-2-shawnq1@163.com>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261229113145.3637415-2-shawnq1@163.com>

On Tue, Dec 29, 2026 at 11:31:45AM +0000, Shawn Shao wrote:
> Ionic user CQs use a userspace completion ring and leave cq->q.ptr NULL. The
> legacy uverbs POLL_CQ handler still dispatches to ionic_poll_cq(),

How?

> which reaches ionic_next_cqe() and dereferences that pointer. Polling a user CQ
> through this command triggers a kernel NULL dereference and oops. Systems
> configured to panic on oops can be brought down.
> 
> Return -EOPNOTSUPP before accessing the ring when it has no kernel mapping.
> Kernel-created CQs continue through the existing polling path.
> 
> Fixes: b83c62055b6f ("RDMA/ionic: Register device ops for datapath")
> Signed-off-by: Shawn Shao <shawnq1@163.com>
> ---
> Tested: KUnit callback regression case with KASAN in QEMU; baseline faults in
>         ionic_poll_cq(), patched kernel returns -EOPNOTSUPP; kernel build;
>         git apply --check; scripts/checkpatch.pl --no-tree --strict.

You claim this is reachable from userspace. Please provide evidence beyond
synthetic tests.

Thanks

> Reproducer and logs: https://gist.github.com/shaos26/9a65fd171b164b07d6dc08df1b4e95f3
> 
>  drivers/infiniband/hw/ionic/ionic_datapath.c | 4 ++++
>  1 file changed, 4 insertions(+)
> 
> diff --git a/drivers/infiniband/hw/ionic/ionic_datapath.c b/drivers/infiniband/hw/ionic/ionic_datapath.c
> index 75f82c21cc037..4f23d9c59de06 100644
> --- a/drivers/infiniband/hw/ionic/ionic_datapath.c
> +++ b/drivers/infiniband/hw/ionic/ionic_datapath.c
> @@ -481,6 +481,10 @@ static int ionic_poll_vcq_cq(struct ionic_ibdev *dev,
>  	if (nwc < 1)
>  		return 0;
>  
> +	/* User CQs are not mapped into the kernel. */
> +	if (!cq->q.ptr)
> +		return -EOPNOTSUPP;
> +
>  	spin_lock_irqsave(&cq->lock, irqflags);
>  
>  	/* poll already indicated work completions for send queue */
> 
