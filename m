Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797945642;
	b=fm1VdmiDYPz5fmcjjTN6HVTrqHy1XtUeFX2DtCjePxVV1zIJnjzcjZrFNNineEBFdjxB
	 CtEWUGhu9R5ImYzx3gDCvRNUbHL6+kYasLYtPAl0CQrTr9T4xi0gVImMlFycRdXw5JnQk
	 ypPyS/D/VL5fNh7D7IL6dAn87lMKlU/crnhlls1XRrqcG0CAai70a+c52kCGpTd3RdMTf
	 O7pUf+vIENmetUJXWJyP5KbeK5eQ4UZnMW4TaYXzOZBfzpXmLCJOzkXSb0SXk8C/XGgNT
	 rwvjpxauN4I5XQZLOXTxCijpvSEqdPMxsNX+UUiaWrbLBXifHneij0arny7Pd4mhHng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797945642;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type;
	bh=YKxaNYGMIur1heuBvioDGPLXHNwpGqOh1+NmTCzewII=;
	b=1QrcnuW8XkJfezUR0VykmV/EFkvhdR3aeCzMLHASB7uiiBRwu7Y0oALd0ri+KKyaABsX
	 QZ4LUVNkJMFRgZcJIiuXxQImzFI1hsCTR7ar9HgxNZZkkWXll7JaUiNhlz8MvLlftNrxc
	 In4WBt0cZWP8mWaZipAV+IqI339OETD96Wms74mg5yZyB3JD232jyvEzv8YVLratsWEXi
	 I9VL+gg+gj6ZA/zFxa8fnsPOwqMtB7Gfm7f/WTF0Tz2AUueEVp/DU2qe9P31mN74hKhP3
	 kBuTGZp6LXluU//+AgKC9vMnDoC0SMRUEjKVRBgP5aGAqhFrT0sDNsBAIEDsVVYvP2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ea7jXHX7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C10FA606A334;
	Tue, 22 Dec 2026 13:20:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ea7jXHX7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E2F6B1F000D9;
	Tue, 22 Dec 2026 13:20:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797945642;
	bh=YKxaNYGMIur1heuBvioDGPLXHNwpGqOh1+NmTCzewII=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=ea7jXHX7UOsllVS1jnkjBlIk+gyTCCT7yA+Ed8+AFkw1CM5wj/3EVStUrsCAQgHZH
	 WawYfK946dAsfAM21yHvRL7g6J45SVOmkMT/ckwi56dL3TFjRFZ4pM5xpQDAu7OGYL
	 mCe3T6lH0H/1jxAMl3jAAmOjQh+YWPj5bjUN4liArJJVluTmPe324Ws1LjXNl9/p0B
	 /Vw9ssFXVdibOXBCKzHU0jDxp3enIBEXrHFXsMfzSlPYfYhhj2z/75gVJJVDnQ5Sju
	 Z+GA0BZDQPfZCERD7FfbhJRFqjurayieULLzweXSvo0XzNi1H2tblw3IM/OfFnyoTB
	 OWEEBNcTd8X7Q==
From: =?utf-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
To: netdev-bot+sashiko@kernel.org
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, donald.hunter@gmail.com,
 magnus.karlsson@intel.com, maciej.fijalkowski@intel.com, corbet@lwn.net,
 saeedm@nvidia.com, leon@kernel.org, tariqt@nvidia.com, mbloch@nvidia.com,
 andrew+netdev@lunn.ch, alexanderduyck@fb.com, daniel@iogearbox.net,
 razor@blackwall.org, hawk@kernel.org, ilias.apalodimas@linaro.org,
 ast@kernel.org, john.fastabend@gmail.com, andrii@kernel.org,
 eddyz87@gmail.com, memxor@gmail.com, netdev@vger.kernel.org,
 bpf@vger.kernel.org, stuclar@meta.com, ripatel@wii.dev, horms@kernel.org,
 sdf@fomichev.me, almasrymina@google.com, dtatulea@nvidia.com,
 skhan@linuxfoundation.org, rdunlap@infradead.org, kernel-team@meta.com,
 martin.lau@linux.dev, song@kernel.org, yonghong.song@linux.dev,
 jolsa@kernel.org, emil@etsalapatis.com, ihor.solodrai@linux.dev,
 mike.marciniszyn@gmail.com, dw@davidwei.uk, cuitao@kylinos.cn,
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-rdma@vger.kernel.org, linux-kselftest@vger.kernel.org
Subject: Re: [PATCH net-next v3 14/15] selftests: net: xsk: Test explicit
 chunk return
In-Reply-To: <179788555641.3133.12554739644946765865@kernel.org>
References: <20261218133846.1145413-15-bjorn@kernel.org>
 <179788555641.3133.12554739644946765865@kernel.org>
Date: Tue, 22 Dec 2026 14:20:40 +0100
Message-ID: <878q1hladz.fsf@all.your.base.are.belong.to.us>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

netdev-bot+sashiko@kernel.org writes:

> [Severity: Medium]
> Does this wait long enough for the sender? sync_endpoints() exchanges
> XSK_PEER_READY, and then each host runs wait_link_up() on its own.
> wait_link_up() polls ETHTOOL_GLINK every 100 ms, and there is no
> barrier afterwards. XDP attach and the bind can bounce the link on
> either host. The remote TX endpoint may therefore start sending a few
> link polls after the RX endpoint gets here.
>
> The RX stream has nb_valid_entries = 0, so receive_pkts() returns at
> once. RX enters validate_rx_full_returns() right after its own link
> came up. It then sleeps rx_full_wait_us, 50 ms for RX_RING_FULL_RETURNS,
> and leaves the loop after RX_FULL_IDLE_POLLS empty polls of about 1 ms
> each. If TX starts some 150 ms later, RX gives up before the first
> packet arrives and fails with "the RX ring never filled".
>
> For er_STAT_RX_FULL the sleep is 200 ms, but rx_full_step_us is 0. If
> the sleep ends before traffic starts, RX drains every batch as it
> arrives, and rx_ring_full may never go up.
>
> The classic validate_rx_full() goes through wait_rx_stat(), which polls
> for the statistic for up to thread_tmout, 20 s on NICs. Could this wait
> within thread_tmout for the first descriptor, or for rx_ring_full,
> before it starts counting idle polls? As it stands, the new cases look
> flaky on NICs whose link takes a few polls to come back.

Yes. I haven't seen it fail, but the race is there. I'll fix that.
