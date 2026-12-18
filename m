Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797555593;
	b=xuuKdybyOHg6VJDnH7s/HTlgKqwmwIutjxi51iVE+TVl11LJ9dtUntGqbAW16gdX0pWt
	 oo8CKM2tDyWzOize0OBGD7TIqtJnAC1VYxhfXzHa4WrfbghdLbjTKbUywJ49GiVThrw9+
	 Zl6ZmAqH5v3Ts1KHvxQwFvPgfV8LjBuPQbozJ1mSsblGPCeK6RZk3IYDrjcbo52E6btNn
	 RsTu0ErFv/GzrpR7ZVJHBECDEtcDi3CV347mjeN1maeKIkOsguKiRpIa8W+1vAmwMnCKK
	 FPKM0TuC1+tU8bhOKwWaGQ3Dg6IVbR2vpA/0EXrvTPK8dtTrCDspDbxfAifNcIVaWkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797555593;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=StN716k6cKFn9oV5SHuU8JE085U5v6qAJvhj9ztclpw=;
	b=YTaxVg1eGdG81ImpM690JQbViQkQTvqI7h+DGHs7Pq7XQ8zctflJIdrtx7ow147WGiqM
	 ZtbieN/hTZYWAeGwIjhMPYEifajRbLZPUkEiBrmiVaFibGp/ksaUdTEUvq08j0h121ipG
	 job88urpLnUL5KKMmrgjTI6stKIjDca6NrUEG4MwTjRD7GnNLmhkgxWyH6MGErvNVZskR
	 xmiTunWTHdCSu98Xs7WSiQcvtf8qcN5UMR8fRCFXLhoDzO5YdXYhqWefFii1FLv/AhjZd
	 LZPcoauCc4crmQNfw9oB9vtwVQ6BKtRTs3feZXjkV0FD72U/oYQYL7QjHHLc72v2r4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eRaguBCI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0DAD606A32D;
	Fri, 18 Dec 2026 00:59:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eRaguBCI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0CF511F000D9;
	Fri, 18 Dec 2026 00:59:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797555592;
	bh=StN716k6cKFn9oV5SHuU8JE085U5v6qAJvhj9ztclpw=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=eRaguBCIwO7YRPyh9ZgFFdPS5p1SOnGXige96kUQtIJgQhNS+WG20RbZ72MdDttwD
	 9SrspOCDXAMRN0vp1v7+IPsy853ZVFqqijl7DrOzg6UQz0T469xfm6m/ZcvToGT0zN
	 YnoeR3seN4Kptfc3HUynJ6nN//4mx7QaM2iFzMXXOEznqJjIvxyiR4T6ThmbP5kXnn
	 DJnRBTvKIz1rX0zNv2OjBrisA/Y+u7TRN5AZQFcfC9qsUQCeFDScdrmybg22Uqg9Cw
	 RyBrl0YG/NJVlA44nNz/6guhA+LG+HLsM8T0SFjnG9OWream1ATMKtOIUjrrtGTUZ/
	 E9ae15L8KKLdA==
Date: Thu, 17 Dec 2026 16:59:51 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Mahanta Jambigi <mjambigi@linux.ibm.com>
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@google.com,
 pabeni@redhat.com, alibuda@linux.alibaba.com, dust.li@linux.alibaba.com,
 sidraya@linux.ibm.com, hidayath@linux.ibm.com, pasic@linux.ibm.com,
 horms@kernel.org, tonylu@linux.alibaba.com, guwen@linux.alibaba.com,
 netdev@vger.kernel.org, linux-s390@vger.kernel.org,
 linux-rdma@vger.kernel.org
Subject: Re: [PATCH net-next] net/smc: validate smc_diag_req length before
 reading diag_ext
Message-ID: <20261217165951.3da812f7@kernel.org>
In-Reply-To: <20261120113708.3950966-1-mjambigi@linux.ibm.com>
References: <20261120113708.3950966-1-mjambigi@linux.ibm.com>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Fri, 20 Nov 2026 12:37:08 +0100 Mahanta Jambigi wrote:
> __sock_diag_cmd() only validates nlmsg_len against sizeof(struct
> sock_diag_req) (2 bytes). smc_diag_handler_dump() schedules a dump
> without a further check, so the dump path reads diag_ext at offset 3 of
> struct smc_diag_req from uninitialised skb tailroom. Add the missing
> nlmsg_len guard, matching every other sock_diag handler.
> 
> Fixes: f16a7dd5cf27 ("smc: netlink interface for SMC sockets")
> Signed-off-by: Mahanta Jambigi <mjambigi@linux.ibm.com>
> ---
>  net/smc/smc_diag.c | 3 +++
>  1 file changed, 3 insertions(+)
> 
> diff --git a/net/smc/smc_diag.c b/net/smc/smc_diag.c
> index 15485a08d9a0..ed578279dcd0 100644
> --- a/net/smc/smc_diag.c
> +++ b/net/smc/smc_diag.c
> @@ -245,6 +245,9 @@ static int smc_diag_handler_dump(struct sk_buff *skb, struct nlmsghdr *h)
>  {
>  	struct net *net = sock_net(skb->sk);
> 
> +	if (nlmsg_len(h) < sizeof(struct smc_diag_req))
> +		return -EINVAL;

Apologies for a (very) late review but I think it'd be more idiomatic
to switch the code which actually accesses the data from nlmsg_data()
to nlmsg_payload() ?
