Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797510716;
	b=jE3g/8q89Fq7ceYKG3bNoj3o2CVaejHDg1/FMtLWol0FmvsRqPAcsYesuf7t5dLXSqOb
	 Ss2kjoUSttC0cBUxk+nKMJSdmAYIB0HyQfpyABCG738DMeaTeOJArGirFgSAWxM+r3fHE
	 47LqR36+0vKMtNuHRxMp4AKrBp/BLbqaOdY9OtuBbFZsr/2RuYi2CY8Ux74Kd987xbqvM
	 fxB+oZbej9h1l08E3WSBBi9OyakB6jE9ebIrqBTeHT9QdaTVZFq31Hz6U28c+IbXwMDQE
	 pQZraC5nATHeJha+2oyuQAIYVOdAdt0emsXEOcLdICUAEH7l/RJVQNsm2kcIyuCQe6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797510716;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=yQLnZtRHcpP8Zzj6+el1biPprMmog0mHGUCg65Gf254=;
	b=v5ulBQcrSEod9+0a41h6WGQah0GorSTb7mTwB1qz/egQQAbsPxNB4btNh6qIWAMB5JDS
	 MgAns18J6hLZyoNanjl4Q+NGIHGw6eOtcvWPfqCRt8SF8wZTj6+p+rSTyDghQew7IX9Hl
	 4zfPl8gEPoGoEYflCleZNEVFK1GecVf9ogT6AmX2hVaCE7dwaM6qIAp0C7hPBiG7F2Glt
	 nu2aRf7eUoTtNVvbJLwWtlepZoSD1YrianLItDpuKMHgOjRIlQ2cjzGyxh2LwARIBJKJ3
	 RioUcDKTCwAxJ7CsDPOspl5XnebLdS7p0ovRzXTAucLb/F+pPWsrI8NLxHBmO0k5wIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EsvAj54S;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F4068606A331;
	Thu, 17 Dec 2026 12:31:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EsvAj54S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D550E1F01564;
	Thu, 17 Dec 2026 12:31:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797510715;
	bh=yQLnZtRHcpP8Zzj6+el1biPprMmog0mHGUCg65Gf254=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=EsvAj54SRrQ/vNdboyWhACl3X7OxZ2rc05ePmfBJ6WtttFeEa/ZioFR1Rp1nsqCAz
	 FWQwNz02OlnlfzodcjSmmjBauZp/+G6kTZKBn7JcfdJgrF1+6oQTBSHORmdOyXuc7i
	 xP7pmDcmm7c+LRFmYanUOso5WEN1YaTq4SDn5Nf/qu3xqQuL/VKhep2GQCF8512BHC
	 a7u4iLI96xFE1/bAiHbt4ts7XWKzet3sFQaATni3rGWDCRfaszFMvgqJiIz/7jdOm+
	 PaxGOzObn/iyKvWgv73vQHQKe8ZuCOfaA/dmmRQMa3fLFLj+2L3knwak9XlP16hoqJ
	 LoSmp5am5RYtw==
Date: Thu, 17 Dec 2026 14:31:51 +0200
From: Leon Romanovsky <leon@kernel.org>
To: Edward Srouji <edwards@nvidia.com>
Cc: Jason Gunthorpe <jgg@ziepe.ca>, linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org, Maher Sanalla <msanalla@nvidia.com>,
	Yishai Hadas <yishaih@nvidia.com>
Subject: Re: [PATCH rdma-next] RDMA/mlx5: Expose the default Q counter set ID
 in query port
Message-ID: <20261217123151.GT32164@unreal>
References: <20261208-mlx5-default-q-counter-v1-1-88c73ad81690@nvidia.com>
 <20261215200422.GH32164@unreal>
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
In-Reply-To: <20261215200422.GH32164@unreal>

On Tue, Dec 15, 2026 at 10:04:22PM +0200, Leon Romanovsky wrote:
> On Tue, Dec 08, 2026 at 07:32:58PM +0200, Edward Srouji wrote:
> > From: Maher Sanalla <msanalla@nvidia.com>
> > 
> > mlx5_ib attaches verbs QPs to a per-port default Q counter set at
> > RST2INIT, unless they are bound to an 'rdma statistic' counter. The
> > port hw_counters in sysfs and 'rdma statistic' read that set.
> > 
> > DEVX QPs bypass this. The application builds the QP context, so
> > counter_set_id is 0 or a private set, and events such as RNR NAK
> > retries and retransmissions never reach the port counters.
> > 
> > The default set is allocated with the shared UID, so firmware already
> > lets DEVX QPs use it. Userspace only lacks a way to learn its ID.
> > 
> > Report it through MLX5_IB_METHOD_QUERY_PORT with a new
> > MLX5_IB_UAPI_QUERY_PORT_DEFAULT_Q_COUNTER_SET_ID flag, in place of the
> > reserved rsvd0. The struct size is unchanged, so older userspace keeps
> > working and newer userspace sees the flag clear on older kernels.
> > 
> > Signed-off-by: Maher Sanalla <msanalla@nvidia.com>
> > Reviewed-by: Yishai Hadas <yishaih@nvidia.com>
> > Signed-off-by: Edward Srouji <edwards@nvidia.com>
> > ---
> >  drivers/infiniband/hw/mlx5/std_types.c    | 16 ++++++++++++++++
> >  include/uapi/rdma/mlx5_user_ioctl_verbs.h |  3 ++-
> >  2 files changed, 18 insertions(+), 1 deletion(-)

<...>

> > diff --git a/include/uapi/rdma/mlx5_user_ioctl_verbs.h b/include/uapi/rdma/mlx5_user_ioctl_verbs.h
> > index ddf05cdae8ebdda544672f370981f582a6d90340..bb62ad2e4b9893aa0e23c2ab198f46172c43196b 100644
> > --- a/include/uapi/rdma/mlx5_user_ioctl_verbs.h
> > +++ b/include/uapi/rdma/mlx5_user_ioctl_verbs.h
> > @@ -99,6 +99,7 @@ enum mlx5_ib_uapi_query_port_flags {
> >  	MLX5_IB_UAPI_QUERY_PORT_VPORT_STEERING_ICM_TX	= 1 << 3,
> >  	MLX5_IB_UAPI_QUERY_PORT_VPORT_REG_C0		= 1 << 4,
> >  	MLX5_IB_UAPI_QUERY_PORT_ESW_OWNER_VHCA_ID	= 1 << 5,
> > +	MLX5_IB_UAPI_QUERY_PORT_DEFAULT_Q_COUNTER_SET_ID = 1 << 6,
> >  };
> >  
> >  enum mlx5_ib_uapi_var_alloc_flags {
> > @@ -115,7 +116,7 @@ struct mlx5_ib_uapi_query_port {
> >  	__u16 vport;
> >  	__u16 vport_vhca_id;
> >  	__u16 esw_owner_vhca_id;
> > -	__u16 rsvd0;
> > +	__u16 default_q_counter_set_id;
> 
> Could you remind me why you need the
> MLX5_IB_UAPI_QUERY_PORT_DEFAULT_Q_COUNTER_SET_ID flag?
> 
> rsvd0 is expected to be 0 when the q-counter is not set. Once it is set,
> rsvd0 will have a value other than 0.

ok, we just follow same pattern as before despite it is not strictly
needed.

Thanks

> 
> Thanks
> 
> >  	__aligned_u64 vport_steering_icm_rx;
> >  	__aligned_u64 vport_steering_icm_tx;
> >  	struct mlx5_ib_uapi_reg reg_c0;
> > 
> > ---
> > base-commit: 1d51d64fd95d2ae784474bb524241395dfa9935f
> > change-id: 20261208-mlx5-default-q-counter-e9a206b71454
> > 
> > Best regards,
> > -- 
> > Edward Srouji <edwards@nvidia.com>
> > 
> 
