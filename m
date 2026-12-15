Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797365067;
	b=llhe+2JekwLY0h2xWon2xNWDBYZc4yp4X5OxBcAJOuX6g8Qxj1GZAJx7CVHxR4A1/AzL
	 Ip5KliXCfNQYRUOSz3RFFwjUQSCdQ4EcBB6Z4lSvFemgBso7UUUzF+3GK5LbITxVCdGuE
	 uejuiPk1CF9GQBwfBt7orm8AoXmIQgNpy9zntbFJdqzV6DyerkLtbDedL/ANWF3SrZ2q8
	 zq+07vE27Cv+gLXF2NtiPNNbbBcwkFW6J0fSqsmc9Ag2uOKPc7nj0R1qEUrbiuuwCF0zT
	 CHDv0AM7Qgs/q8R5zM++1m6Dtc58xecu+l0lCpeyTXnDNsfVSlLJeoN8bS7nnH/zwRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797365067;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=loKtwdiiPpU7oQBag3UwZaooKH8wUeY/ZhYntQFjTv8=;
	b=k5PRWlX/+w4gJZSUmF+Zfh2CN4P9DexK4pUFi9CcxQhkCGYaTVaAg//rup0LADOO4AJU
	 SLrz/QUCc/W3OEDpJhTTIs5/6qbZ9L8WCxjpt8K82I2lrQQwFdYNvJrqeyeqGmkQOghsD
	 zrKGGp2UN1y8zNxFE/c8MDS72t9YYhyUVa3XY9PV9ziJbAaKbJP7xptpE/s/iE5fjPcZW
	 VAFj8VTG+oGaengWMgK76SPsh4wlwa8bYaTyJj8F/SjF7CqPjdY9NVmFFduPagMq50egW
	 UioYqnqwDJILJscE6C9IJ6SgBd9tHqGcZrq+IpklzwpK63MTd4cVqskpXNkpgoxojXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eo6XMSZn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 303A4606A31D;
	Tue, 15 Dec 2026 20:04:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eo6XMSZn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 50A2F1F00936;
	Tue, 15 Dec 2026 20:04:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797365067;
	bh=loKtwdiiPpU7oQBag3UwZaooKH8wUeY/ZhYntQFjTv8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=eo6XMSZnyg7ksGqpsYcfcXXZ70whF0IL0Gj4oCYUVKS2MFpSKIUCVzTZ92h3g7L8+
	 ccL/GBpOMd0CGuYT1SiEgQFMGOt64GGBkFhL3O+0Fb1/PHMK/ZV7Sot/TX+is7hqJi
	 bPzrt4irq861/Lsp60AL/a1aRpsll30waV5+zn4mYbTgjmQKWlmADAuNtLBD8KNZZa
	 7LOqqT7Fewy6P+gw5Iwgyx42/sews/A+PNfYAWviGPObfAoEJzGnXRamNjuvp+Bqcc
	 SZfMkEgK/yitRssKv0BYo5+fBYQuSXLIJqAUxL5ie9SiGRprA5ZkucauUxrBcsKzuE
	 uzmWpTakf2HPw==
Date: Tue, 15 Dec 2026 22:04:22 +0200
From: Leon Romanovsky <leon@kernel.org>
To: Edward Srouji <edwards@nvidia.com>
Cc: Jason Gunthorpe <jgg@ziepe.ca>, linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org, Maher Sanalla <msanalla@nvidia.com>,
	Yishai Hadas <yishaih@nvidia.com>
Subject: Re: [PATCH rdma-next] RDMA/mlx5: Expose the default Q counter set ID
 in query port
Message-ID: <20261215200422.GH32164@unreal>
References: <20261208-mlx5-default-q-counter-v1-1-88c73ad81690@nvidia.com>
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
In-Reply-To: <20261208-mlx5-default-q-counter-v1-1-88c73ad81690@nvidia.com>

On Tue, Dec 08, 2026 at 07:32:58PM +0200, Edward Srouji wrote:
> From: Maher Sanalla <msanalla@nvidia.com>
> 
> mlx5_ib attaches verbs QPs to a per-port default Q counter set at
> RST2INIT, unless they are bound to an 'rdma statistic' counter. The
> port hw_counters in sysfs and 'rdma statistic' read that set.
> 
> DEVX QPs bypass this. The application builds the QP context, so
> counter_set_id is 0 or a private set, and events such as RNR NAK
> retries and retransmissions never reach the port counters.
> 
> The default set is allocated with the shared UID, so firmware already
> lets DEVX QPs use it. Userspace only lacks a way to learn its ID.
> 
> Report it through MLX5_IB_METHOD_QUERY_PORT with a new
> MLX5_IB_UAPI_QUERY_PORT_DEFAULT_Q_COUNTER_SET_ID flag, in place of the
> reserved rsvd0. The struct size is unchanged, so older userspace keeps
> working and newer userspace sees the flag clear on older kernels.
> 
> Signed-off-by: Maher Sanalla <msanalla@nvidia.com>
> Reviewed-by: Yishai Hadas <yishaih@nvidia.com>
> Signed-off-by: Edward Srouji <edwards@nvidia.com>
> ---
>  drivers/infiniband/hw/mlx5/std_types.c    | 16 ++++++++++++++++
>  include/uapi/rdma/mlx5_user_ioctl_verbs.h |  3 ++-
>  2 files changed, 18 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/infiniband/hw/mlx5/std_types.c b/drivers/infiniband/hw/mlx5/std_types.c
> index 40048a64f2a08dea48622562d473b1cbe9631b05..0986027531ce8a4eb4b27221794c85fd360c349c 100644
> --- a/drivers/infiniband/hw/mlx5/std_types.c
> +++ b/drivers/infiniband/hw/mlx5/std_types.c
> @@ -10,6 +10,7 @@
>  #include <linux/mlx5/eswitch.h>
>  #include <linux/mlx5/vport.h>
>  #include "mlx5_ib.h"
> +#include "counters.h"
>  
>  #define UVERBS_MODULE_NAME mlx5_ib
>  #include <rdma/uverbs_named_ioctl.h>
> @@ -109,6 +110,19 @@ static int fill_multiport_info(struct mlx5_ib_dev *dev, u32 port_num,
>  	return 0;
>  }
>  
> +static void fill_q_counter_info(struct mlx5_ib_dev *dev, u32 port_num,
> +				struct mlx5_ib_uapi_query_port *info)
> +{
> +	u16 set_id;
> +
> +	set_id = mlx5_ib_get_counters_id(dev, port_num - 1);
> +	if (!set_id)
> +		return;
> +
> +	info->default_q_counter_set_id = set_id;
> +	info->flags |= MLX5_IB_UAPI_QUERY_PORT_DEFAULT_Q_COUNTER_SET_ID;
> +}
> +
>  static int fill_switchdev_info(struct mlx5_ib_dev *dev, u32 port_num,
>  			       struct mlx5_ib_uapi_query_port *info)
>  {
> @@ -183,6 +197,8 @@ static int UVERBS_HANDLER(MLX5_IB_METHOD_QUERY_PORT)(
>  			return ret;
>  	}
>  
> +	fill_q_counter_info(dev, port_num, &info);
> +
>  	return uverbs_copy_to_struct_or_zero(attrs, MLX5_IB_ATTR_QUERY_PORT, &info,
>  					     sizeof(info));
>  }
> diff --git a/include/uapi/rdma/mlx5_user_ioctl_verbs.h b/include/uapi/rdma/mlx5_user_ioctl_verbs.h
> index ddf05cdae8ebdda544672f370981f582a6d90340..bb62ad2e4b9893aa0e23c2ab198f46172c43196b 100644
> --- a/include/uapi/rdma/mlx5_user_ioctl_verbs.h
> +++ b/include/uapi/rdma/mlx5_user_ioctl_verbs.h
> @@ -99,6 +99,7 @@ enum mlx5_ib_uapi_query_port_flags {
>  	MLX5_IB_UAPI_QUERY_PORT_VPORT_STEERING_ICM_TX	= 1 << 3,
>  	MLX5_IB_UAPI_QUERY_PORT_VPORT_REG_C0		= 1 << 4,
>  	MLX5_IB_UAPI_QUERY_PORT_ESW_OWNER_VHCA_ID	= 1 << 5,
> +	MLX5_IB_UAPI_QUERY_PORT_DEFAULT_Q_COUNTER_SET_ID = 1 << 6,
>  };
>  
>  enum mlx5_ib_uapi_var_alloc_flags {
> @@ -115,7 +116,7 @@ struct mlx5_ib_uapi_query_port {
>  	__u16 vport;
>  	__u16 vport_vhca_id;
>  	__u16 esw_owner_vhca_id;
> -	__u16 rsvd0;
> +	__u16 default_q_counter_set_id;

Could you remind me why you need the
MLX5_IB_UAPI_QUERY_PORT_DEFAULT_Q_COUNTER_SET_ID flag?

rsvd0 is expected to be 0 when the q-counter is not set. Once it is set,
rsvd0 will have a value other than 0.

Thanks

>  	__aligned_u64 vport_steering_icm_rx;
>  	__aligned_u64 vport_steering_icm_tx;
>  	struct mlx5_ib_uapi_reg reg_c0;
> 
> ---
> base-commit: 1d51d64fd95d2ae784474bb524241395dfa9935f
> change-id: 20261208-mlx5-default-q-counter-e9a206b71454
> 
> Best regards,
> -- 
> Edward Srouji <edwards@nvidia.com>
> 
