Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796700168;
	b=ug45QzfKtZUg0DYanRz/auIZKIX98PrgbnGh81fm10R5kHVJYM8H9PBqHq5LLOqmWTI9
	 gTLkYkcMLysHP7iCiEwCjII2weOQfFhhH5sUgT3Bv4FrRFsiLwkbV0DUDGEEq/W9GKs0f
	 Tr4RT2Fx/BF3pFNRfJiXNK2ok7LduskZW24asagW/zAYZlquNFNgdyTum5yRoNfNIeUOf
	 yu7Bocd6O4qs17A/Hk+dpa59JM7BfnkEf4sNcyOJ7S0/kuNey6tDmfX7CHcqBpoPL9Cy8
	 mRJsc1/toZsRKaWe5ou08YufJwdEsArS4Lk+0Um5Wr6/CfCt36sjJYdf9q+IDbw0gLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796700168;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=7cpYTn0F2OUe7zOqO8/Dwv+vJCrqn0kGB1xRs0Mb5TQ=;
	b=NLl9KCyRYwNOO2NP7kHUeIjY0HC4kfSwGHqBqMDX6Hn+Y8qxFJPWHiDWnGhZBHQOBUEy
	 Pf8SkhE3jCL0zJBDRpMRrVCaf8tp5QPo6nY82JmMQ1Cdic3DrM1RQysr6av7XlM8SuCGP
	 RDDHiSHkt/o/jQVlBHF6aUPGSWFfpZoZpRhBoxwpwPmY8ozZlR95DppVyAjopMzZ60SI8
	 N9dWfQ8ZkHmD8aboUVfECMf8OB+qgm/7VKRFC4QYDHldXwNJHJG2wFjk1prP0rIctbQzA
	 gxzZQfDH3L8D1iGpznoyJOQgl+jJY8b1FEbYTpEhv/atjqct9BICwyxUq4bgYYWwOVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UoveWfsM;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12537606A682
	for <linux-rdma@vger.kernel.org>; Tue,  8 Dec 2026 03:22:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12537606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UoveWfsM
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-3869f03af6aso643530eec.1
        for <linux-rdma@vger.kernel.org>; Mon, 07 Dec 2026 19:22:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796700167; x=1797304967; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=7cpYTn0F2OUe7zOqO8/Dwv+vJCrqn0kGB1xRs0Mb5TQ=;
        b=UoveWfsMuFFeC9HB3W7i0KcLi1e8RvTQNt5MAvSsGLGOQKsGxEDxRtKM01eK4Ktoys
         Rv/Q3ENsxGn54f55zJccxeD/aONIMnD7XsBbkU6P1KmK0bV6Eid9+f9Dxc2bVCzt7VOG
         Agfvbd5WC3ZHG++taUoua1mNpqH7qTXNpHICxXis6H94ZyOTGfRAdIYhsNz05r2rfwg1
         SsYqV0s90oSCQuzi4XII+VIbhluSum1OKmI4Z9FQbsPa7BoUHBND/ixsE1fe9Awnhsl5
         6JNup6zIyTD4OKurgHSHOjzIWz0v1WxBUZe5rSdMEanaREtj49ozI6OJw90pL8C7CoR8
         f8HA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796700167; x=1797304967;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7cpYTn0F2OUe7zOqO8/Dwv+vJCrqn0kGB1xRs0Mb5TQ=;
        b=dzwaRXW+tLmy7n1nmzHQGbr5zm1T/lWDJ6xSV17sE3FSlBZiG6rENoM5by5UmLbeaW
         SkidRosjRgAPuJmNsVGtolfskla6suAtvRHavi/x5y90HWv79TRTswkCtRtGMBdiVAtL
         aWKsbTWJtrvrmffHbLSZb1npRCZUxf+g111N6kKZHcSQt1inLG5bq3DljARAVP/Y5hxX
         AIf4seVaK6OZv8mkjMy3btPUaj2WgGhjLU1efbi7gU3MZeKMTfU8vrZoAXnieM5eST9A
         AW7RzEfZSy0t6yOu090NZ0UF34COf1sf1IrRJQ5zBP9D5AJhv90C2GRnaq+yyllTUzJH
         2MiQ==
X-Forwarded-Encrypted: i=1; AL+hErHwbNgZJ1aLAyFXpHWOL/dAQfAO+irQknGOmtZU7aijCtO4g1JQROuPJHJO3tLn7I1GjjY6ZeKUeL9O@vger.kernel.org
X-Gm-Message-State: AB4q+uHEVfJDmGymLOcFKCosC4J/u99ldSNtt0CVXDfgg6oLXAKUr9ae
	cES7mU8IgFRYjH2sOYPjFK0xa6DvF4Xbv4nIrm47hcbtjPeiTpazLmzB
X-Gm-Gg: AZFdTZczHrHAMIkKJZvxrNmfjQCWBmAwurPzzmc0J5d5B8Tsc4A4xgEFaqSCk+qpo2/
	ysilEmiKRYIXdRcROZDxeDWhjQ9tUKkhX5GpLXKylyVukegLiLVpD72yxwOp5jjMtBWCJgQrX4F
	c1/+DWXoCuz1+GroL1xK0+25hjb4NYyIv2zeHThASIJaFTlh6peeRR4JzV40qx+u5bJ9rsz+LVp
	QImwSNlIOalaH2EGsBumIy/R4Y7pEfP6+h/as0CNPfTR3JWTMJgsg1c+5EpXhRvQIKUFfP4tuQ/
	uo5BVe2ip0ZM6iqjRmmQRt7e8Otb91N9/rqSwxbCjQl9gMyPxfdEBmfvUqZ8E0BuDeEPRHKcaOL
	GG2TQ0HvJVxiCmSfblIgURIoauYX/P4Ni0CQsmaneSeWGj4nkJAurrAkEmdrho1rcqEu5KSoJa5
	A9ZD828FLHg4dHobillNfZNOA7HaymVBvwjxLu480bo2f3VqoAssjed+ilKJwTZAVyGGwsZXoXR
	QBueEb85Kk4Rx07h4PmOXWlEkHBAow1wybf/oYBRoXiUtd8kLdWStm9/ZXeOV/gY0Jg8NrvlHwp
	0hNERy/eaGH8+nN+A61cr54xaeNaqaTCEy2Snw==
X-Received: by 2002:a05:693c:414e:10b0:383:9f52:e54d with SMTP id 5a478bee46e88-389abd655b5mr1660246eec.8.1796700166947;
        Mon, 07 Dec 2026 19:22:46 -0800 (PST)
Received: from [192.168.29.85] ([2405:201:8026:213e:cfff:1cea:75cb:fc9b])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bcc82sm51713386eec.14.2026.12.07.19.22.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 19:22:46 -0800 (PST)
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
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net] net/mlx4: fix missing error code in SR-IOV
 validation
From: mdshahid03@gmail.com
To: willemb@google.com
Cc: netdev-bot+sashiko@kernel.org, mdshahid03@gmail.com, tariqt@nvidia.com, 
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org, 
 kuba@kernel.org, pabeni@redhat.com, matanb@mellanox.com, 
 ogerlitz@mellanox.com, jackm@dev.mellanox.co.il, netdev@vger.kernel.org, 
 linux-rdma@vger.kernel.org
In-Reply-To: <willemb.11a26608d0051@google.com>
References: <20261130031453.15554-1-mdshahid03@gmail.com>
 <179609503866.3146.730672463716113079@kernel.org>
 <willemb.2289dc378a528@google.com> <willemb.11a26608d0051@google.com>
Date: Tue, 08 Dec 2026 08:52:22 +0530
Message-Id: <179670014294.25670.8244957379947486146.b4-reply@b4>
X-Mailer: b4 0.16.0

Hi Willem,

Thanks for review.

One clarification regarding your review: should the discovery and testing 
information requested by netdev-bot+sinfo be included directly in the commit 
message, or would you prefer it in the cover letter / patch description?

Thanks,
Shahid.

On 2026-12-05 22:09 -0500, willemb@google.com wrote:
> willemb@ wrote:
> > netdev-bot+sashiko@ wrote:
> > > Thank you for your contribution! Sashiko AI review found 2 potential
> > > issue(s) to consider.
> 
> > > Critical: 0 · High: 1 · Medium: 0 · Low: 1
> 
> > > If you believe none of the issues are legitimate, please reply to each
> > > issue of Medium severity or higher and explain why the AI is wrong.
> > > If any of them are legitimate and you plan to respin, please let  
> > patchwork
> > > know by including "pw-bot: cr" as a separate line at the end of your  
> > reply
> > > (one such reply per series is enough).
> 
> > > - [High] The fix is incomplete.
> > > - [Low] The commit message understates the impact and leaves out when  
> > the
> > >    bug triggers.
> 
> > > --
> 
> > > net/mlx4: fix missing error code in SR-IOV validation
> 
> > > The patch sets err to -EINVAL when SRIOV_VALID_STATE() fails in the
> > > non-SYS_EQS branch of mlx4_load_one(). Before this, the function jumped
> > > to err_sriov with err still 0 and reported success.
> 
> > > > Otherwise, mlx4_load_one() may return success even though
> > > > SR-IOV initialization failed.
> 
> > > [Severity: Low]
> > > This isn't a bug, but could the commit message describe the impact more
> > > precisely?
> 
> > > When mlx4_load_one() returns 0 here, the err_sriov->err_adev unwind has
> > > already done all of this:
> 
> > >    - disabled SR-IOV
> > >    - decremented pf_loading
> > >    - freed dev_vfs
> > >    - released HCA ownership
> > >    - freed dev_cap
> > >    - cleaned up the adev state
> 
> > > Probe or a reload then reports success for a device that has already
> > > been torn down.
> 
> > > It could also say when SRIOV_VALID_STATE() can fail. As far as I can
> > > tell, the only way is through the failure exits of mlx4_enable_sriov(),
> > > when dev->flags already has MLX4_FLAG_SRIOV set (existing_vfs != 0):
> 
> > > drivers/net/ethernet/mellanox/mlx4/main.c:mlx4_enable_sriov() {
> > >      ...
> > > disable_sriov:
> > > 	atomic_dec(&pf_loading);
> > > free_mem:
> > > 	dev->persist->num_vfs = 0;
> > > 	kfree(dev->dev_vfs);
> > > 	dev->dev_vfs = NULL;
> > > 	return dev_flags & ~MLX4_FLAG_MASTER;
> > > }
> 
> > > If the dev_vfs allocation fails, for example, this leaves  
> > MLX4_FLAG_SRIOV
> > > set without MLX4_FLAG_MASTER.
> 
> > > The Fixes: target 7ae0e400cd93 goes back to 2014. Should this also carry
> > > Cc: stable@vger.kernel.org? Documentation/process/maintainer-netdev.rst
> > > now asks netdev patches to follow the standard stable rules.
> 
> > > > diff --git a/drivers/net/ethernet/mellanox/mlx4/main.c
> > > b/drivers/net/ethernet/mellanox/mlx4/main.c
> > > > index 036135df23bf1..c3661a346c19e 100644
> > > > --- a/drivers/net/ethernet/mellanox/mlx4/main.c
> > > > +++ b/drivers/net/ethernet/mellanox/mlx4/main.c
> > > > @@ -3519,6 +3519,7 @@ static int mlx4_load_one(struct pci_dev *pdev,
> > > int pci_dev_data,
> > > >  				dev->flags = dev_flags;
> > > >  				if (!SRIOV_VALID_STATE(dev->flags)) {
> > > >  					mlx4_err(dev, "Invalid SRIOV state\n");
> > > > +					err = -EINVAL;
> > > >  					goto err_sriov;
> > > >  				}
> > > >  				err = mlx4_reset(dev);
> 
> > > [Severity: High]
> > > Are there two more SR-IOV validation sites in mlx4_load_one() with the
> > > same problem? Both jump to err_fw while err is still 0 from the
> > > successful mlx4_QUERY_DEV_CAP() just before:
> 
> > > drivers/net/ethernet/mellanox/mlx4/main.c:mlx4_load_one() {
> > >      ...
> > > 			err = mlx4_QUERY_DEV_CAP(dev, dev_cap);
> > > 			if (err) {
> > > 				mlx4_err(dev, "QUERY_DEV_CAP command failed, aborting.\n");
> > > 				goto err_fw;
> > > 			}
> 
> > > 			if (mlx4_check_dev_cap(dev, dev_cap, nvfs))
> > > 				goto err_fw;
> > >      ...
> > > }
> 
> > If there are more such cases, please fix them all in one go.
> 
> Actually
> 
> Please combine this patch with your separate mlx4_load_one() patch (both  
> resolve the sibling sites flagged by Sashiko on each other) and include the  
> discovery and testing information requested by netdev-bot+sinfo. If these  
> legacy SR-IOV error paths are untested, please target [PATCH net-next] (now  
> open) with Cc: stable+noautosel@kernel.org # untested fix to unlikely  
> driver error path while keeping the Fixes and Reviewed-by tags.
> 
> > pw-bot: cr
> 
> 


