Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796788789;
	b=AY0SvUNyX8p3nxV0tR3rtPHx+u04BVnyHpLc9BiIKcAC1iV2gkwWWOnMpuXgc/PEzk8w
	 AYTG+Z+KxtIS+nUgRoRHLyG89xy0NvpnFyabAM3PWJSwD22isS6lmRUAn1ezXe5L/OQO+
	 6kmoOW5BOY9jrTzLS96j1ua7ahsRt8/e6ExdHoivZ8hBLlrY8jaAC13YjmQdWKvHDFeV3
	 r3YeyktUykgvbA4jdUlEgnkbDeFv3JChz+ysA8ZUIqQLYcYo4YcRSmn+n7Kr6/hM0Mwph
	 D1x9mdkrnYJsM6Z8llxk3t55Z1fWracxox/2wK7xYOx2wNP8RBe80XDjrl4gZu79JdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796788789;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=ajbury5b3NwQKPnAF4VciRyo6vtffJAmJtTMI/YKzZI=;
	b=yIMkc/fqunsCRKFsgsT23DO1QplP1gzVqb8jK+dssQks90GJHX8aZ87ZVWzGGdSA3qeR
	 xDrWIJs0IgKClWZmQ5b/FKuJI2Ak4xbaS3TAbpiLobYSU2TYuI5P40aKOdnkW8WyV6ilA
	 +4QHeKHxys+bm6M6kjtsy17KcwfDkZumfmxQFbULfYDQ6FwSsIuSbVZzQ55Ihl7zGWgNW
	 H9UgvS65dcR2FWjM+20vwpl1P7LAiHXODonRCqK1OtRzUZEGHgn+TuSGTVkh2c/cKyG6I
	 vhmpgloiZ7yawtUsvTIAKEV7aXRJXviEltmifqgx5po4W/RxQiMZTODu6+8i7fdnSAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="Al/gMHcu";
	arc=none smtp.remote-ip=209.85.222.198
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68F45606A687
	for <linux-rdma@vger.kernel.org>; Wed,  9 Dec 2026 03:59:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68F45606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Al/gMHcu
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f2005ce21so109945485a.3
        for <linux-rdma@vger.kernel.org>; Tue, 08 Dec 2026 19:59:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796788788; x=1797393588; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ajbury5b3NwQKPnAF4VciRyo6vtffJAmJtTMI/YKzZI=;
        b=Al/gMHcuSOoNTKOqlOU8alIBkCeGSOkND0dILSR4q3lBYpkCqBHl1Iw3e4DLF7YAO9
         yAYI6la7XCGuixYRfqqfMZUJfsMfACE+2i0TGo5wF6pDqivYeJ+hQ9L5q/uIn/za3zTv
         WNRAPJi9CmUNmts1m35OBIOZCCPWlFJxzhzIL9grj7XnfkVq1YMWfSWrbjpnDLMKCYan
         q0Drr8VzapeCE6xjf9m4WbrfhxKXtjcDPf6WXeN81d8+uVJHuGh/cj2Q4ow5YVyeGaM5
         REEDj6sfi1MAhmviVyh03vhN08i3p2r0VDmAzl5PiZaevN28VZOQ5g4RqvZi8ba0i2rT
         SafA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796788788; x=1797393588;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ajbury5b3NwQKPnAF4VciRyo6vtffJAmJtTMI/YKzZI=;
        b=kNCpYfH1jsRT8YeUDzqkGdyfXl5RuXASAGy7+IjtiV9yWN3KfbxmMJJbDsYPrksJLT
         Pt06DB+Z6FoQCa8DO4cB+J3wGhSiBWKnTC30FsFyyVfqQO2LHcb3RsXvkPwRCEGdZBG2
         5bcH8D/NgIvAFhYFH3oRN8OnP7n2P7JCI67ItI7FqdLv/u0Wn6Jn3OAoEMS6MyCkjMnI
         GUlWsmViOi1vsCJy+l2vk34VuK5yiy2n9NhuWg2gwQFcg5x4CJb58VKTCQ3jTHOcbYMN
         Ulx1HzavTLF5H+DdrvBe0hGAmetn26vmbcw1BNn8xI5W0akt51s1EZs/tRPmsG4gai+Z
         WswQ==
X-Forwarded-Encrypted: i=1; AL+hErE5/oE/kQm4t16gC05k1tTAXO7w7Wy0TBkDN4P/I1k5Zcz2LJQK222BEi09j9QDUjSBSz/foB6q2UwH@vger.kernel.org
X-Gm-Message-State: APuU4Z9risT6yiHt0qiineiIoEJcIhi1NtWVK5jRC7RhGr8FqBfvHjt4
	aLw4yyTc0k/6MW5N5ny7ZcWXm9jI7NehAviDhTgomEeQF2IhstOOtSkA0ctUqJwsjEJ/7KuEPT0
	NeWAE4NmQiA==
X-Received: from qkkp5.prod.google.com ([2002:a05:620a:1125:b0:94a:746c:2766])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:6f0e:b0:94a:934:6e87
 with SMTP id af79cd13be357-94ac2f85daamr251916785a.50.1796788787724; Tue, 08
 Dec 2026 19:59:47 -0800 (PST)
Date: Tue, 08 Dec 2026 22:59:46 -0500
In-Reply-To: <179632710033.3146.5432425460925812356@kernel.org>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261202194338.3593396-1-tariqt@nvidia.com> <179632710033.3146.5432425460925812356@kernel.org>
Message-ID: <willemb.e1bd7d63aeaa@google.com>
Subject: Re: [PATCH net] net/mlx5: Serialize command interface flush
From: Willem de Bruijn <willemb@google.com>
To: netdev-bot+sashiko@kernel.org, tariqt@nvidia.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, netdev@vger.kernel.org, pabeni@redhat.com, 
	willemb@google.com, gal@nvidia.com, leon@kernel.org, 
	linux-rdma@vger.kernel.org, mbloch@nvidia.com, moshe@nvidia.com, 
	saeedm@nvidia.com, shayd@nvidia.com, udar@nvidia.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

netdev-bot+sashiko@ wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
>=20
> Critical: 0 =C2=B7 High: 1 =C2=B7 Medium: 0 =C2=B7 Low: 0
>=20
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>=20
> - [High] The patch only partly closes the permit-splitting deadlock it
>   targets.
>=20
> --
>=20
> net/mlx5: Serialize command interface flush
>=20
> This commit adds a mutex, cmd->flush_lock, around mlx5_cmd_flush(). Two
> concurrent flushes can split the cmd->vars.sem permits and spin forever,
> and the mutex prevents that. The scenario given is the fatal health work
> calling enter_error_state() without intf_state_mutex while the PCI error
> handler enters error state.
>=20
> > diff --git a/drivers/net/ethernet/mellanox/mlx5/core/cmd.c b/drivers/ne=
t/ethernet/mellanox/mlx5/core/cmd.c
> > index 84583dc5eb1c0..4874c81b642a8 100644
> > --- a/drivers/net/ethernet/mellanox/mlx5/core/cmd.c
> > +++ b/drivers/net/ethernet/mellanox/mlx5/core/cmd.c
> > @@ -1876,6 +1876,7 @@ void mlx5_cmd_flush(struct mlx5_core_dev *dev)
> >  	struct mlx5_cmd *cmd =3D &dev->cmd;
> >  	int i;
> > =20
> > +	mutex_lock(&cmd->flush_lock);
> >  	for (i =3D 0; i < cmd->vars.max_reg_cmds; i++) {
> >  		while (down_trylock(&cmd->vars.sem)) {
> >  			mlx5_cmd_trigger_completions(dev);
>=20
> [Severity: High]
> Does this cover every function that collects all the permits?
>=20
> Two other functions in cmd.c also take every cmd->vars.sem permit one at =
a
> time, and they do not take flush_lock:
>=20
> drivers/net/ethernet/mellanox/mlx5/core/cmd.c:mlx5_cmd_allowed_opcode() {
>     ...
> 	for (i =3D 0; i < cmd->vars.max_reg_cmds; i++)
> 		down(&cmd->vars.sem);
> 	down(&cmd->vars.pages_sem);
>     ...
> }
>=20
> mlx5_cmd_change_mod() has the same loop. It is reached through
> mlx5_cmd_use_events() and mlx5_cmd_use_polling().
>=20
> If one of these runs at the same time as mlx5_cmd_flush(), the two can
> still split the max_reg_cmds permits. The collector would then sleep in
> down() forever.
>=20
> mlx5_cmd_flush() would spin in its down_trylock() loop. Calling
> mlx5_cmd_trigger_completions() there would not help. No regular command
> slot can be allocated while the two collectors hold every permit, so
> ~bitmask & MLX5_CMD_MASK is 0 and nothing is completed.
>=20
> This looks reachable in the scenario from the commit message. The fatal
> health work drops intf_state_mutex before it flushes:
>=20
> mlx5_fw_fatal_reporter_err_work()
>     mutex_unlock(&dev->intf_state_mutex);
>     enter_error_state(dev, false);
>         mlx5_cmd_flush()
>=20
> mlx5_pci_err_detected() calls mlx5_unload_one() before
> mlx5_drain_health_wq():
>=20
> mlx5_pci_err_detected()
>     mlx5_enter_error_state(dev, false);
>     mlx5_error_sw_reset(dev);
>     mlx5_unload_one(dev, false);
>     mlx5_drain_health_wq(dev);
>=20
> The unload path reaches both collectors:
>=20
> mlx5_unload_one()->mlx5_unload()->mlx5_eq_table_destroy()->destroy_async_=
eqs()
>     mlx5_cmd_allowed_opcode(dev, MLX5_CMD_OP_DESTROY_EQ);
>     mlx5_cmd_use_polling(dev);
>         mlx5_cmd_change_mod()
>=20
> create_async_eqs() on the load path calls mlx5_cmd_allowed_opcode() and
> mlx5_cmd_use_events() in the same way.
>=20
> If this happens, the PCI error handler or the load/unload thread sleeps
> forever in an uninterruptible down() while holding devl_lock and
> intf_state_mutex. The health kworker keeps spinning in mlx5_cmd_flush().
>=20
> Should mlx5_cmd_allowed_opcode() and mlx5_cmd_change_mod() take the same
> mutex? If so, a more general name than flush_lock would fit better. The
> comment in struct mlx5_cmd in include/linux/mlx5/driver.h ("serialize
> command interface flush") would need updating as well.
>=20
> >  			cond_resched();
>=20

Please respond to this report
