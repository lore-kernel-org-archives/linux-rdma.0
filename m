Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797347135;
	b=Wu+Ja+OhyppVQdhtTrHhkxe6huvCyrz1bNhvDtTMdZqGgJs/XL5z2xNQPtwKQYNZrTwR
	 24gTOl6BD9JQ5DRv6H32uNANeebKtkUkd6w9AeInMH6q83IpZoX32QKoAKM/CC2DsQopG
	 Tvo6oUmSDcfor5dS/c3+jAeXArnS2d3M925QtARiUsPsiZo9I5Q9iOK8PR0tUsu7q/TeA
	 H2HOhW3DAFzVKbfUnHt/n5Seop6Z3JdEP02yPs3/tUyAju8fhOnnUCYxunf1an2jHyk5L
	 lnw0CKUBPjFRMILsQyoJI1XLbGBp46WBR2+l1vfjxz6k4ob89potruQaVmCxGRoTJJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347135;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=n5tdaPDAG5SLEI+mmyyvcgSCroKULgcaBZnV4af+Z4M=;
	b=RB8XnO7uXwCGkbbjUOQVdQgVtRdTi8AQZkNfaTWuf7GJUA8iIhlc3k45yuZixNN/jKxr
	 J1mxuzlODDorYVyRaCVIzyz3GdmoK32OkreV3dr4GtHLDyVOQd3Js5PSZ6QaljeMUq1o0
	 tc9c8DsA40nxGBYJHQMLbbmq7H+BLOkcR2gifZV1d79EY06hQH3vOcX9rPnTI7PELSxRT
	 lErR7VHcOPmJuFlzFePgA1YPT9HVCd6nYFJVZLAEkKoeD+C8DSSqcK8EhJFohAEEM5sHc
	 qFpIF5XqLXs5KHUeASnOSzyPP6a9iPKEiDR4oLJ0oiJeaX1VK/rgdqcBRGtJ+1niiaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="R0/FW6mE";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DFA0606A322;
	Tue, 15 Dec 2026 15:05:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R0/FW6mE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 37ECD1F01566;
	Tue, 15 Dec 2026 15:05:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797347135;
	bh=n5tdaPDAG5SLEI+mmyyvcgSCroKULgcaBZnV4af+Z4M=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=R0/FW6mE0QL7MOdA5YTmLpvLf5DXDks80xRojxuX86xe2Cs3j+W9Yuv/+W1ffSDaR
	 OuIJJ9a1ZhiefhQzE5x+PQFJe+qAldEsS6a1h7kwQTJOm9l4aO5aiimlpXYh4e38k+
	 eeAZC+iGBxoFBhASJym2stWTJqpLBIbqVj7EXWNESABc43JhOasEz7J1frVyVoKfiw
	 sNXJCqKUa0DMpvT0lVQuiAzUEd6Gon3K3WdfjiFgRPoOWbvW37g0t89QD0T1gTaf2v
	 vbsNvG7W3gWDhE6nIMFhlZNA/DiZHhWkBB/JFEvcu9Fk2bgkIYygvL/iFf/zdbs7DO
	 PiGxOx3jiOm5Q==
Date: Tue, 15 Dec 2026 17:05:29 +0200
From: Leon Romanovsky <leon@kernel.org>
To: Michael Margolin <mrgolin@amazon.com>
Cc: sashiko-reviews@lists.linux.dev, linux-rdma@vger.kernel.org
Subject: Re: [PATCH for-next 1/7] RDMA/core: Rename Completion Counters
 object to Completion Actions
Message-ID: <20261215150529.GD32164@unreal>
References: <20261208163818.18476-1-mrgolin@amazon.com>
 <20261208163818.18476-2-mrgolin@amazon.com>
 <sashiko-outbox-257107@kernel.org>
 <20261209074326.GA7800@dev-dsk-mrgolin-1c-b2091117.eu-west-1.amazon.com>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261209074326.GA7800@dev-dsk-mrgolin-1c-b2091117.eu-west-1.amazon.com>

On Wed, Dec 09, 2026 at 07:43:26AM +0000, Michael Margolin wrote:
> On Tue, Dec 08, 2026 at 04:55:26PM +0000, sashiko-bot@kernel.org wrote:
> > Thank you for your contribution! Sashiko AI review found 1 potential
> > issue to consider:
> > - [High] RDMA/uapi: renaming shipped 7.3 UAPI identifiers breaks
> >   userspace builds
> > --
> > 
> > commit 85366bca0ab4421a001ad86d5e2e88f202d7a5fe
> > Author: Michael Margolin <mrgolin@amazon.com>
> > 
> > RDMA/core: Rename Completion Counters object to Completion Actions
> > 
> > This patch renames the Completion Counters uverbs object, driver ops, and
> > UAPI identifiers to Completion Actions so that counters become one action
> > type within a generic completion action object.
> > 
> > [ ... ]
> > 
> > > diff --git a/include/uapi/rdma/efa-abi.h b/include/uapi/rdma/efa-abi.h
> > > index 2094b4bcc5cf2..ff927e1945f27 100644
> > > --- a/include/uapi/rdma/efa-abi.h
> > > +++ b/include/uapi/rdma/efa-abi.h
> > > @@ -168,8 +168,8 @@ enum efa_mr_methods {
> > >  };
> > >  
> > >  enum efa_comp_cntr_create_attrs {
> > > -	EFA_IB_ATTR_CREATE_COMP_CNTR_COMP_BUFFER = (1U << UVERBS_ID_NS_SHIFT),
> > > -	EFA_IB_ATTR_CREATE_COMP_CNTR_ERR_BUFFER,
> > > +	EFA_IB_ATTR_COMP_CNTR_CREATE_COMP_BUFFER = (1U << UVERBS_ID_NS_SHIFT),
> > > +	EFA_IB_ATTR_COMP_CNTR_CREATE_ERR_BUFFER,
> > >  };
> > >  
> > >  #endif /* EFA_ABI_USER_H */
> > > diff --git a/include/uapi/rdma/ib_user_ioctl_cmds.h b/include/uapi/rdma/ib_user_ioctl_cmds.h
> > > index 3e482a4338f9d..b8bd331e8ef9a 100644
> > > --- a/include/uapi/rdma/ib_user_ioctl_cmds.h
> > > +++ b/include/uapi/rdma/ib_user_ioctl_cmds.h
> > > @@ -57,7 +57,7 @@ enum uverbs_default_objects {
> > >  	UVERBS_OBJECT_ASYNC_EVENT,
> > >  	UVERBS_OBJECT_DMAH,
> > >  	UVERBS_OBJECT_DMABUF,
> > > -	UVERBS_OBJECT_COMP_CNTR,
> > > +	UVERBS_OBJECT_COMP_ACTION,
> > >  };
> > 
> > [ ... ]
> > 
> > > diff --git a/include/uapi/rdma/ib_user_ioctl_verbs.h b/include/uapi/rdma/ib_user_ioctl_verbs.h
> > > index 0abcbf1c39734..63734ca155182 100644
> > > --- a/include/uapi/rdma/ib_user_ioctl_verbs.h
> > > +++ b/include/uapi/rdma/ib_user_ioctl_verbs.h
> > > @@ -312,13 +312,13 @@ enum ib_uverbs_comp_cntr_modify_op {
> > >  	IB_UVERBS_COMP_CNTR_MODIFY_OP_INC,
> > >  };
> > >  
> > > -enum ib_uverbs_qp_attach_comp_cntr_op {
> > > -	IB_UVERBS_QP_ATTACH_COMP_CNTR_OP_SEND = 1 << 0,
> > > -	IB_UVERBS_QP_ATTACH_COMP_CNTR_OP_RECV = 1 << 1,
> > > -	IB_UVERBS_QP_ATTACH_COMP_CNTR_OP_RDMA_READ = 1 << 2,
> > > -	IB_UVERBS_QP_ATTACH_COMP_CNTR_OP_REMOTE_RDMA_READ = 1 << 3,
> > > -	IB_UVERBS_QP_ATTACH_COMP_CNTR_OP_RDMA_WRITE = 1 << 4,
> > > -	IB_UVERBS_QP_ATTACH_COMP_CNTR_OP_REMOTE_RDMA_WRITE = 1 << 5,
> > > +enum ib_uverbs_qp_attach_comp_action_op {
> > > +	IB_UVERBS_QP_ATTACH_COMP_ACTION_OP_SEND = 1 << 0,
> > > +	IB_UVERBS_QP_ATTACH_COMP_ACTION_OP_RECV = 1 << 1,
> > > +	IB_UVERBS_QP_ATTACH_COMP_ACTION_OP_RDMA_READ = 1 << 2,
> > > +	IB_UVERBS_QP_ATTACH_COMP_ACTION_OP_REMOTE_RDMA_READ = 1 << 3,
> > > +	IB_UVERBS_QP_ATTACH_COMP_ACTION_OP_RDMA_WRITE = 1 << 4,
> > > +	IB_UVERBS_QP_ATTACH_COMP_ACTION_OP_REMOTE_RDMA_WRITE = 1 << 5,
> > >  };
> > >  
> > >  #endif
> > 
> > [Severity: High]
> > Does renaming these UAPI enum tags and constants in place break userspace
> > builds against updated kernel headers?
> > 
> > Although the numeric IDs are unchanged, these UAPI names already shipped in
> > Linux 7.3 via b3818ea4ad1e ("RDMA/core: Add Completion Counters support"),
> > c1c13e596f65 ("RDMA/core: Expose Completion Counter capabilities to
> > userspace"), and 0e8e94c15091 ("RDMA/efa: Add Completion Counters support").
> > 
> > Removing UVERBS_OBJECT_COMP_CNTR, the comp_cntr method and attribute enums in
> > ib_user_ioctl_cmds.h, ib_uverbs_qp_attach_comp_cntr_op in
> > ib_user_ioctl_verbs.h, and EFA_IB_ATTR_CREATE_COMP_CNTR_* in efa-abi.h breaks
> > compilation of existing userspace such as rdma-core against newer headers.
> > 
> 
> Agreed that renaming keeping binary compatibility is acceptable.
> https://lore.kernel.org/all/20261126161723.GU774860@unreal/

Michael, you are right. "Although the numeric IDs are unchanged" - this
is the most important part of sashiko response.

Thanks

> 
> Michael
> > -- 
> > Sashiko AI review · https://sashiko.dev/#/patchset/20261208163818.18476-1-mrgolin@amazon.com?part=1
> 
