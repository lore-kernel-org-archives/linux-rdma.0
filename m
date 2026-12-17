Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797534861;
	b=02+Q8bMPZqSAPU7Mo1bPHiagJacM9Fvr8autgTAGNwZJjCZ2ewTTzX4PtiPGXCb9EBOI
	 eFWZ/Y+HAIIweIlM8ONVPZl8smPBwQjxVkH9+p/qnDyb3D/TxxivsB5BlHhXzxiLnNXVD
	 OkZLO/iJOvShN1X/4tuabmgvZEcoEQRuPSYPz3TG30b7hjfeUr5LGeWn3Tig8y/MJOir3
	 a1NyAeSx5f3Tn6N9tcIJJXFhKX+bM0DjDbVbl6gu2onxO6AOVXjGwp/XQg4/suopumwXj
	 ioyYcISRJ5wjGMZA76Q1E39FxSyzW3gY6G4D78T8Q9HgmRD1xoQFRvZ+VAeHmGP5M5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797534861;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2GsJQVEOFWeNpOe6TCGzI0q1o/lyPEmQkFcGjZPA7no=;
	b=Wl9sS6vmi833k7Dc05N+G5k1RYh/b7QHGWhzSQwt5nbUj7+nN3PqJaZLHNEg9KpknbBG
	 kgHJQajfZDQxKW4S9RNk3w4Kwn54IrGX1HCjVBl91qMxACxL/BlU6oMtgAlKYlI1lEvva
	 t0BacEuoaW4Bjft4R+LPoQBGjWQcjfTEiAIPynwcwWCXGlqBeOJ3izmgPwiAw22iCh41m
	 xbTQQvnWnymhx1nQLSOIpbiqn9wL7A6tt6ssYVsByRYBXVktnctQZdOwjXDuJPlUpAGeo
	 n1NyxD+JBn3jnWHnrEMUpbQSu4GscqVN0ZL8+J/QywoFNtciPcsNRhhuQDnjFYa64hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L+gsEV6b;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54EB0606A684
	for <linux-rdma@vger.kernel.org>; Thu, 17 Dec 2026 19:14:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L+gsEV6b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF8361F000D9;
	Thu, 17 Dec 2026 19:14:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797534860;
	bh=2GsJQVEOFWeNpOe6TCGzI0q1o/lyPEmQkFcGjZPA7no=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=L+gsEV6bmoE8IuZPyrMpkamp1FGJ7B9bL+GY1/l7BxkoKO4iGGVSnFYmgKqoPpadP
	 vsMgD/dj67VbReD5OvRGNM59l9MyLB8y2eC7M4ruPBBtByZ81sOzC9/2ngNyyfzlun
	 CITTrW/DHCRPwGjqslJr0msKHEgVx2EEylIAvVSMrR3A2P2GnxWx/i8XIJn1djinwL
	 XXXYAWWYEf0vg7+R/6x0Pn+WknrjqIcMu7tIZeJtB7NGbN2WQYGlou+LgGl6fggy2G
	 XjZk52e3lfneCQmIbsUwR/m4Pa7WHJ5yPX4qZBYUzyVcyP7kRm6YBqknhCcwdzb7lO
	 /eEy/2UY0J3Kg==
Message-ID: <sashiko-outbox-276022@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH rdma-next v4 08/14] RDMA/core: job and job key objects
Reply-To: sashiko-reviews@lists.linux.dev
To: "Eric Davis" <eric.davis@broadcom.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261217-uet-ib-core-v4-8-e4e3e9075b44@broadcom.com>
References: <20261217-uet-ib-core-v4-0-e4e3e9075b44@broadcom.com>
 <20261217-uet-ib-core-v4-8-e4e3e9075b44@broadcom.com>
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
Date: Thu, 17 Dec 2026 19:14:20 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] RDMA/uverbs: UVERBS_METHOD_JOB_ADDR_INSERT() ignores ah_attr
  reserved bytes
- [Low] RDMA/uverbs: UVERBS_METHOD_JOB_ALLOC() rewrites explicit
  port_num 0 to port 1
--

commit 7d393bb9e9c76c7829c70b9d7cc55e7444a08181
Author: Eric Davis <eric.davis@broadcom.com>

RDMA/core: job and job key objects

This commit adds the core job and job key uverbs objects, along with device
operations, resource tracking, and ioctl handlers for managing jobs, job
address tables, fd export/import, and job keys.

> diff --git a/drivers/infiniband/core/uverbs_std_types_job.c b/drivers/inf=
iniband/core/uverbs_std_types_job.c
> new file mode 100644
> index 0000000000000..4f2657599f99a
> --- /dev/null
> +++ b/drivers/infiniband/core/uverbs_std_types_job.c
> @@ -0,0 +1,645 @@

[ ... ]

> +static int UVERBS_HANDLER(UVERBS_METHOD_JOB_ALLOC)(
> +	struct uverbs_attr_bundle *attrs)
> +{

[ ... ]

> +	/* The rest are optional and an absent attribute reads as -ENOENT
> +	 * which IS_UVERBS_COPY_ERR() checks.
> +	 */
> +	ret =3D uverbs_copy_from(&attr.port_num, attrs,
> +			       UVERBS_ATTR_ALLOC_JOB_PORT_NUM);
> +	if (IS_UVERBS_COPY_ERR(ret))
> +		return ret;
> +
> +	ret =3D uverbs_copy_from(&attr.sgid_index, attrs,
> +			       UVERBS_ATTR_ALLOC_JOB_SGID_INDEX);
> +	if (IS_UVERBS_COPY_ERR(ret))
> +		return ret;
> +
> +	/* the table is sized once, every index is checked against it */
> +	if (!attr.max_addr_entries ||
> +	    attr.max_addr_entries > ib_dev->attrs.max_addr_entries)
> +		return -EINVAL;
> +
> +	/* the port carries the job's traffic, so it has to be one we have */
> +	if (!attr.port_num)
> +		attr.port_num =3D rdma_start_port(ib_dev);
> +	if (!rdma_is_port_valid(ib_dev, attr.port_num))
> +		return -EINVAL;

[Severity: Low]
Should UVERBS_METHOD_JOB_ALLOC reject an explicit port_num of 0 instead of
rewriting it to rdma_start_port(ib_dev)?

IS_UVERBS_COPY_ERR() hides whether UVERBS_ATTR_ALLOC_JOB_PORT_NUM was omitt=
ed
(-ENOENT) or explicitly set to 0.  On non-switch devices where ports start =
at
1, an explicit 0 silently selects port 1 instead of returning -EINVAL.

Checking ret =3D=3D -ENOENT before applying rdma_start_port(ib_dev) would k=
eep
the default when omitted while rejecting an explicit 0.

[ ... ]

> +static int UVERBS_HANDLER(UVERBS_METHOD_JOB_ADDR_INSERT)(
> +	struct uverbs_attr_bundle *attrs)
> +{

[ ... ]

> +	ret =3D uverbs_copy_from_or_zero(&uah, attrs,
> +				       UVERBS_ATTR_JOB_ADDR_INSERT_AH_ATTR_EX);
> +	if (ret)
> +		return ret;
> +
> +	if (index >=3D job->max_addr_entries)
> +		return -EINVAL;
> +
> +	ret =3D copy_ah_attr_from_uverbs_ah(job->device, &ah_attr.ah_attr,
> +					  &uah.ah_attr);
> +	if (ret)
> +		return ret;

[Severity: Low]
Are uah.ah_attr.reserved and uah.ah_attr.grh.reserved missing a zero check
before copy_ah_attr_from_uverbs_ah()?

uverbs_copy_from_or_zero() only checks trailing bytes past
struct ib_uverbs_ah_attr_ex, and copy_ah_attr_from_uverbs_ah() ignores both
reserved bytes.  Accepting non-zero values in this new ioctl prevents using
them later, unlike UVERBS_METHOD_AH_CREATE which rejects them with -EINVAL.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-uet-ib-cor=
e-v4-0-e4e3e9075b44@broadcom.com?part=3D8
