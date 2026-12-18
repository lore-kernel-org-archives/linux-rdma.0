Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797630269;
	b=3L0QxLkE3wwVjr2ey0hf77++JiyTIWZKdj/d+WxalI28mUVyjEWcn/BXKO79SEXnwtSH
	 DX8m0JoVzLh0mR7r7zHN6CIrmFXweoUc5BmNurU8MRNX9+Hdveg0j0fQD45633DSufxnB
	 gmCt06H/yRLv5RNX45CAlOdmd2SmO9t36OAj9GCiFMIwEDvOYz64WpqeXwyMAJRmAJM9V
	 q5qgooL6BrL0qW2LarOeuXjXnkah7kIIVcoATvb27hDpu8pGi1NnOF9NCP2Rry2AytgHQ
	 Hc1wlPBwi3YXfb9Ehjak0z91CtqS7bGIcHkSxKHtqg0ck6ppJs9lbjNfDthDzG5AsMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797630269;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=gU3uY9jC+ZSaH2GCg+05wLrLBtlogObtIY/tbfj1FXI=;
	b=G22z/z15tsNUHjOxFNBfA5dxkPA25rYTnmiC8QRg1H39mhBG5qtClB9ygL+TvwcHHIO0
	 xcBTnadYYeJlqbaoRs4lpTA4/6QbP9hwixlqwJVmHjI1nd3NQpAjiADbnrI3YLpYMNav/
	 fJNQu4KiYqFl7bQ/yikM/bmRzGcyFRUf9cD6Tm/aA+5LVqoIvYiNaMu3gdpjFAu1uPc0D
	 cwAY1qrVNgl8yMA7MYi9ZTCxgGaswQ6J34enlhYujtftztPJFcExKB05TorxqNubvskzg
	 WK10xCgtPJBujEQKM64mOLFHAzGeANAKHOsHfUxJgdRkbDWV40SI1P3nl4tqRsLan2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=luEJ8CfC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 483F3606A32D
	for <linux-rdma@vger.kernel.org>; Fri, 18 Dec 2026 21:44:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=luEJ8CfC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD1CF1F000D9;
	Fri, 18 Dec 2026 21:44:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797630268;
	bh=gU3uY9jC+ZSaH2GCg+05wLrLBtlogObtIY/tbfj1FXI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=luEJ8CfCK65l6Cwck130XykLJnC+b8ax8doNqIbNMr0nKyCvG0XIcWILesWdR8Pyx
	 dNHum0LjfkeaWaI9sCswxmhEZ9JpZPo/L5r3OOVGd7SmZle2NcFNmBp9betVPUSGcG
	 cBV/GHbruiAT+gSJ+YW6gGR+ue8pJJNpzIgWnO46dWLM9Qip6TFifZhedrN8auWQa6
	 efYOSkPMaGaqR4NCfbQK7R9XNEMwYXPmxSIYjObFuDHpfd0qOyB15VZuW6Vv/WRupV
	 gCMx9zdKC4iP+VtuPvkZ+MpDjEYI9e02KjeEe2m4Ay3WkKp2BwSYD11KgX1W8xm+Dv
	 +GqjLNnFlkZkA==
Message-ID: <sashiko-outbox-278707@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v2 2/4] net/mlx5e: TC, add a table for IPsec
 decrypted packets
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexandre Cassen" <acassen@corp.free.fr>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261217214412.1857499-3-acassen@corp.free.fr>
References: <20261217214412.1857499-1-acassen@corp.free.fr>
 <20261217214412.1857499-3-acassen@corp.free.fr>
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
Date: Fri, 18 Dec 2026 21:44:28 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] net/mlx5e: race on tc->t and tc->postdecrypt.rule in flower
  add/del
--

commit 38a718967da7136b5dbebe8dd16af64c7fc0c30a
Author: Alexandre Cassen <acassen@corp.free.fr>

net/mlx5e: TC, add a table for IPsec decrypted packets

This commit adds a NIC TC postdecrypt flow table for IPsec decrypted
packets that forwards them to the TC chain 0 root table while offloaded
filters exist, and to the TTC table otherwise.

> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c b/drivers/ne=
t/ethernet/mellanox/mlx5/core/en_tc.c
> index 6fff9a16b28ce..cc99d3d9fb7d7 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c

[ ... ]

> @@ -1310,6 +1395,16 @@ mlx5e_add_offloaded_nic_rule(struct mlx5e_priv *pr=
iv,
>  			rule =3D ERR_CAST(tc->t);
>  			goto err_ft_get;
>  		}
> +
> +		err =3D mlx5e_tc_postdecrypt_set_dest(tc, tc->t);
> +		if (err) {
> +			mlx5_chains_put_table(nic_chains, 0, 1,
> +					      MLX5E_TC_FT_LEVEL);
> +			tc->t =3D NULL;
> +			mutex_unlock(&tc->t_lock);
> +			rule =3D ERR_PTR(err);
> +			goto err_ft_get;
> +		}
>  	}
>  	mutex_unlock(&tc->t_lock);

[ ... ]

> @@ -1443,7 +1539,8 @@ static void mlx5e_tc_del_nic_flow(struct mlx5e_priv=
 *priv,
>  	 */
>  	mutex_lock(&tc->t_lock);
>  	if (!mlx5e_tc_num_filters(priv, MLX5_TC_FLAG(NIC_OFFLOAD)) &&
> -	    !IS_ERR_OR_NULL(tc->t)) {
> +	    !IS_ERR_OR_NULL(tc->t) &&
> +	    !mlx5e_tc_postdecrypt_set_dest(tc, mlx5_get_ttc_flow_table(ttc))) {
>  		mlx5_chains_put_table(mlx5e_nic_chains(tc), 0, 1, MLX5E_TC_FT_LEVEL);
>  		tc->t =3D NULL;
>  	}

[Severity: Medium]
Can concurrent flower additions and deletions race on tc->t and leave
tc->postdecrypt.rule pointing to the TTC table while an offloaded filter
is active?

mlx5e_setup_tc() sets unlocked_driver_cb =3D true, so
mlx5e_configure_flower() and mlx5e_delete_flower() run concurrently
without rtnl_lock().

mlx5e_configure_flower() checks tc->t before inserting into tc->ht,
while mlx5e_delete_flower() removes from tc->ht before
mlx5e_tc_del_nic_flow() checks mlx5e_tc_num_filters():

CPU0 (add filter B)               CPU1 (delete filter A)
                                  mlx5e_delete_flower()
                                    rhashtable_remove_fast() /* nelems=3D0 =
*/
mlx5e_configure_flower()
  mlx5e_add_offloaded_nic_rule()
    mutex_lock(&tc->t_lock)
    /* tc->t !=3D NULL, skip set_dest */
    mutex_unlock(&tc->t_lock)
    mlx5_add_flow_rules()
                                    mlx5e_tc_del_nic_flow()
                                      mutex_lock(&tc->t_lock)
                                      /* num_filters() =3D=3D 0 */
                                      mlx5e_tc_postdecrypt_set_dest(ttc)
                                      mlx5_chains_put_table(...)
                                      tc->t =3D NULL
                                      mutex_unlock(&tc->t_lock)
  rhashtable_lookup_insert_fast() <-- filter B active, postdecrypt -> TTC

Decrypted IPsec packets then bypass active offloaded TC filter B until
another filter is added.

In the reverse direction, mlx5e_tc_del_nic_flow() clears tc->t before
mlx5_tc_ct_delete_flow() unregisters CT offload callbacks, so a
concurrent CT offload work item in mlx5e_add_offloaded_nic_rule() can
recreate tc->t and point tc->postdecrypt.rule back to it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217214412.1857=
499-1-acassen@corp.free.fr?part=3D2
