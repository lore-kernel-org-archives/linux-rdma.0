Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588607;
	b=puNI+R7p9jHCud0tYt6aT1bfwQbtj1jf1Wy+5Zdg62HXiwhYjLzBjWByzq9rNuXhcOEW
	 gbMt6/NBGe96febXU3Jw6KVCS9nVGtGVx/vSsGyld23SKUSShdcJIuyw2HinY9SQrGuln
	 GbYKfrfgm9dhfPuDmTByt7fOAeazJN1xx9enyHaXLMRXTvzWO+mbL9T3La99IW7ueHSIo
	 UvIwY1FecKIKC94WGBHBVxoO3UMW0T4CCvNzOuGlXPU4A3W0dk+G5+4VvaluqHlPrr1Kq
	 Wm/66D0u3LaBT2NEqretHoByLhXkfmfHP356IETBjJz9AtbM1ln8d8NmnXtuxu/WGqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588607;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=vLxxuy680ijP7wDDRPpqlAgxV+QOzSVAq1CIBRe9xu0=;
	b=yJPHts3MU0KgJFfEyfF0MnapceQQHyfkEYEMR4aKTyLQMmQOdudJ8ILglvmINM0qzZKV
	 5DE5RqxJJQceIft0as79y17+c9I7PJcqor/HMzZYKHp/UzDcIUkCbhRls6bzGNmK+AnHe
	 hE8EZrpRSSImM/rGxbHwAj0VZbj3X1vRVkQHJZe1L1EilvdJTauiylmQww4MWbqGDBIAW
	 ELDsthRVXkkkXU7/ECwxOVGb2MiiDYdPg7wo7sjYL6aEA2ohUmT8Q7Ov3I4q6h2rIXJG7
	 bYmmXfagFvV3gW9LdKPJ7OV82l5WMOASsb6ZMclGStsrTbXdXaBatW5Sh2VwASIJ94Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="cL/zoZ0b";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EAED606A338
	for <linux-rdma@vger.kernel.org>; Fri, 18 Dec 2026 10:10:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cL/zoZ0b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2AAE81F000DB;
	Fri, 18 Dec 2026 10:10:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797588607;
	bh=vLxxuy680ijP7wDDRPpqlAgxV+QOzSVAq1CIBRe9xu0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cL/zoZ0bVZdKOAnulV9xJH2k0tiXdwr7Q8rdZx5PPLfMJuIqSIFgPF82zxSY01XgK
	 4IRY0KNO8q9jAvaEhYjpKl785nt7g//c5zZ5IgoXBi0pMQHDtxRuMt0+18i9xoZXc1
	 yPBsUFC+L5fmnornpEQw9K9KZSpL9ZxMvC8e8LtAtFTk9voi4CRtdei0r1n339GcW4
	 jAPyyNGczKyaGvg4XdMudJs4D2zvRO1p7puLLW4L7bYEECKE1dKWDbIt28IKfnMPRx
	 dWEidmcKmC/FZl0uYbeBTJTYbGPxfsBBgGBCMz3T6RzU7UZbh90Den83ChjmXnspO2
	 eHUkLac/EH5Yg==
Message-ID: <sashiko-outbox-277266@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v6 5/7] selftests: forwarding: tc_flower: test
 the GTP-U TEID key
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexandre Cassen" <acassen@corp.free.fr>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261217100953.1155893-6-acassen@corp.free.fr>
References: <20261217100953.1155893-1-acassen@corp.free.fr>
 <20261217100953.1155893-6-acassen@corp.free.fr>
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
Date: Fri, 18 Dec 2026 10:10:06 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] selftests: tc_flower: short test payload masks
  __skb_flow_dissect_gtpu() bug
--

commit 9779682cc7b2cfdfa9b416d2fe307460c79679f8
Author: Alexandre Cassen <acassen@corp.free.fr>

selftests: forwarding: tc_flower: test the GTP-U TEID key

This commit adds match_gtpu_teid_test() to tc_flower.sh to test software
matching of GTP-U TEID filters, rejection of filters without UDP destination
port 2152, and non-matching of other GTP versions and short packets.

> diff --git a/tools/testing/selftests/net/forwarding/tc_flower.sh b/tools/=
testing/selftests/net/forwarding/tc_flower.sh
> index b58909a931129..24dbbce84275a 100755
> --- a/tools/testing/selftests/net/forwarding/tc_flower.sh
> +++ b/tools/testing/selftests/net/forwarding/tc_flower.sh

[ ... ]

> @@ -280,6 +281,79 @@ match_vlan_test()
>  	log_test "VLAN match ($tcflags)"
>  }
> =20
> +match_gtpu_teid_test()
> +{
> +	RET=3D0

[ ... ]

> +	# Too short for a GTP-U header. A port can pad it with zeros
> +	$MZ $h1 -c 1 -a $h1mac -b $h2mac -A 192.0.2.1 -B 192.0.2.2 \
> +		-t udp "sp=3D2152,dp=3D2152,p=3D00:00:00:00" -q

[Severity: Medium]
Does starting this short payload with 00:00:00:00 mask a missing UDP length
check in __skb_flow_dissect_gtpu()?

On an Ethernet port that pads short frames to 60 bytes, TC ingress runs
before ip_rcv_core() trims the padding.  __skb_flow_dissect_gtpu() (from
commit "net: flow_dissector: add a GTP-U TEID key") never checks
hdr->udp.len against sizeof(_hdr), so it reads into the zero-padding.

Because 0x00 decodes as version 0, this packet misses filter 102 on version
alone and the test passes without verifying short-header rejection.  A
truncated GTPv1 packet (such as p=3D30:ff:00:00) over a padded Ethernet port
reads version 1 and TEID 0 from the padding, falsely matching filter 102.

__skb_flow_dissect_gtpu() should reject packets with non-zero
ntohs(hdr->udp.len) < sizeof(_hdr), and using a truncated GTPv1 payload
like p=3D30:ff:00:00 here would exercise that check on padded ports.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217100953.1155=
893-1-acassen@corp.free.fr?part=3D5
