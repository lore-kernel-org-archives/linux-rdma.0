Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797848003;
	b=l8vgTSOAnKbLUL5jHS5M+FpWolihd+ysc+UksfoxkWXr3HcMvWa52sXkNOQVTQg+1oD/
	 diaYLlSKk9iaz7dU6Oibe1ZyklwrY8Vk8OebrsSfcA4g6XEXu+C6fGJoi+kAeSPbnZVQc
	 pb0E6TnVNiZ1QcYDnianIKN8FHAD4Sfsplk/kfl+H/cHmt9BpV85gqhx6dknOY6OiybM+
	 e5Tfmbx+Tpf4Odd03A/XeUuI4C26HU4SqRU/4oEu2j33TTDgiM3nJMVIoTymit6NgJkiy
	 RRXp2Nb/MZ728I5YnY10Fkx5ha+Rx1PUUwi3zTv9KH1YiEy597vCq34eN/D/WkjQK9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797848003;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5B+2iZZKbKnlceX+qq/0C6Kpz9KVaMTaagR1o1wBMO4=;
	b=5lOMwLaC1eXw7eGfCxxKep/CFJfgNBA6eYe1/1ofOwMPvcypsUo8JmelMNmxbEunQ2SL
	 c3HoQIqUKqsct7vaT4rVpK7tb6ao0ITMD8ccV9FP1Ba828wVnj9SvRA/mzeYyt8SyrTS8
	 MiOGEbR9YHXo3XINRGm/bOxnE0Mr56aUrQbCE1D5M6mlhlKTPIZKxn8Vb5FqOprDClClv
	 pkOh/dcWrf5KHDE+K5uxHPi9lpQ5MLjDEOqm8vpe4BP3iVbFbPZnBphKOkd0xttaO0bK2
	 k/rIfwIDMF8Mu0x1lP4LJWWaLZYOBE76G0on982NTwbv0Lw+gU/dDEyJa3LLQrhquHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DNeEKvjy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AFD9606A31A
	for <linux-rdma@vger.kernel.org>; Mon, 21 Dec 2026 10:13:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DNeEKvjy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 52B4D1F000D9;
	Mon, 21 Dec 2026 10:13:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797848003;
	bh=5B+2iZZKbKnlceX+qq/0C6Kpz9KVaMTaagR1o1wBMO4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DNeEKvjy/sCUYySmqYVyRg9UYnhwTL4f9e9zgoo42SPQJjDA2LwmSwNugjuqHo/1G
	 g5/s6b/iXkD7NkSbgGEff+vxigzwmPCAW2t4UYxutS34FMLS5mXfMFTjaXGjvvzU86
	 FwQ9zALvmI5YgOgILvlC+Vc1+V+xczq+dpyI5eCjA3FJ0QZmq33NNoVjI3zqJ8K35/
	 8UJdbsIwv641RXZ87MG3lHj8CMLtdXjmfeqHSAoZUYSeP2AbUtRvp86bxn/BPM/C8z
	 SIgendWtsZdYoAzpSNWVfqkAHzt/mOQZJn4itt7RTr04tj8vVb73LmiOWbvw+HaYpe
	 mmyWPWqA0blSw==
Message-ID: <sashiko-outbox-281434@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net] net/mlx5e: Fix check of Socket Direct queue
 counters in ethtool stats
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tariq Toukan" <tariqt@nvidia.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261221100559.3191430-1-tariqt@nvidia.com>
References: <20261221100559.3191430-1-tariqt@nvidia.com>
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
Date: Mon, 21 Dec 2026 10:13:22 +0000

> q_counter_any() increments the device index in the loop body, while
> mlx5_sd_for_each_dev() already increments it. The check skips every
> other device, so with Socket Direct the queue counter of the secondary
> device is never checked. If only the secondary device has a queue
> counter, rx_out_of_buffer is not reported in ethtool -S.
>=20
> Drop the extra increment.
>=20
> Tested on a ConnectX-6 Dx Socket Direct netdev of two PFs, in a test
> build that allocates no queue counter for the primary. Before the fix,
> rx_out_of_buffer was not reported while packets were dropped for lack
> of RX buffers. With the fix, it is reported and counts the drops of
> the secondary.
>=20
> Fixes: 7f525acbccdf ("net/mlx5e: Support per-mdev queue counter")
> Signed-off-by: Tariq Toukan <tariqt@nvidia.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221100559.3191=
430-1-tariqt@nvidia.com?part=3D1
