Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797451444;
	b=Qg9RXmzueUYCSOKvZR2CNV0bOYsqNiP8CyrGLMLoFGkdRBCv+w7kHk3tTb9kEIKobq+p
	 upijviY6ueGR5Lr68wHgguvMJYXbIE75VuFEBU7uAINr3u2bnrnhaL1QGcpNGfY2yWBZa
	 wVllE95+us5SGRZuNMY7vf9xS2wyFX2OCgo5w/vhftpt1XotL65tTBxQURpx30omtdx+w
	 XcuFJi/AbrbxLXJr9yJTmYhAWS3swCLZAxFimhyyFsKZ2If/Em3jjQbjFj0u1CzjQuCGW
	 hBiqxeD9eNGWrImf9+FWttASAPsKeal83pdklnk77Nwio0f/ROX9GL4o1CpYANONQzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797451444;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=niorAN+sCrsVX9J9NBCXn53b9T6BEHSUATxZSVj/EQM=;
	b=i+t027bNm2tq1T8VBlmdUjLScEslXmPBMYPuFopOKPAKW9SMfT96tHFXy7cod9ruih7I
	 +L/BjFTdmv0zYbuUWrSzHJew06fVUvD9RBAlp70tevWQrAUPGYt5KSi5EtAGvtD8R68Fi
	 H7nk+eIZOC/Wrg8wd+mKlJ+g//vgtP3wosQyYcye3DAhmRMcyKMn21izuGk/mURQO7M0l
	 uhRu8ZOTkMTPIq/Y5xThsWkseaNQvuEv1W87e8eFcQh3TmUgeezIvn1awAy3sx37U4U9H
	 43lKDFdLPL43d2IOXx7N1yFfaAbxzuAio0Lk/HAQYSKjxqTHFJltDd5JfjCH5HUn2+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=2dHpbqK8;
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1A89606A33F
	for <linux-rdma@vger.kernel.org>; Wed, 16 Dec 2026 20:04:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1A89606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=2dHpbqK8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=From:Cc:To:Date:Message-ID;
	bh=niorAN+sCrsVX9J9NBCXn53b9T6BEHSUATxZSVj/EQM=; b=2dHpbqK8tcTukkMxKC9/8Kb1k2
	ZLJO3e+nq75QrSvgrY/Qdvx+xTvN+nSuTIAeKCcWD9s+OqnNiV/hCmkh2RPYCV++4Qauxj/q7fhKt
	4DJCSkZInj7BgexIHLta+i7QJDlB/spD2gZsi92Tjs5zXCuliniiz7Cq3HPe7ZtufTqVFD6JlHUt4
	7xx5hgQNBavSBBqIzUC+C5FZNM+zTT88LbULC6WjQaQHhlk21G+lDtQaK5fyqOTvj9k1ojnkpYqmK
	J057bgT4rpm6iSS3XPYzKLu//19kwd6tcMDN5G9Ptq52gRQurx5/BrVZ0RUwV5X3aYT+rtzZZNviS
	PndONpBVClXq+Oe00JeTlkyUnpLHGF48RBbs39I7RAzTpoKVpF29Qc9Y0wApjcIxL+pJxRiKYXo5a
	0SIb53VvsZobW+mvdFQV9UfxfH5sf0YEufQgbcinlnj1j91qOu7w7AQA7cgzPuI/2h1riwhCtEewl
	oKvjMttVbY7Qb8Vmb2NRf8+O;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xdvEH-00000003oHq-3P7o;
	Wed, 16 Dec 2026 20:04:01 +0000
Message-ID: <88835b33-e6bd-4ff4-938b-c2e51b847a4e@samba.org>
Date: Wed, 16 Dec 2026 21:04:01 +0100
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/3] RDMA/cma: reject a pending IB/RoCE connect in
 rdma_disconnect()
To: Leon Romanovsky <leon@kernel.org>
Cc: sashiko-reviews@lists.linux.dev, linux-rdma@vger.kernel.org
References: <cover.1796215022.git.metze@samba.org>
 <sashiko-outbox-245836@kernel.org> <20261215092738.GB32164@unreal>
Content-Language: en-US
From: Stefan Metzmacher <metze@samba.org>
In-Reply-To: <20261215092738.GB32164@unreal>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Leon,

Am 15.12.26 um 10:27 schrieb Leon Romanovsky:
> On Wed, Dec 02, 2026 at 01:02:23PM +0000, sashiko-bot@kernel.org wrote:
>> Sashiko has finished reviewing this 3-patch series:
>>
>> - Patch 1: no issues found.
>> - Patch 2 ("RDMA/cm: add ib_cm_reject_pending_connect()"): 1 potential
>>    issue (1 High)
>> - Patch 3 ("RDMA/cma: reject a pending IB/RoCE connect in rdma_d..."): 4
>>    potential issues (1 High, 2 Medium, 1 Low)
>>
>> Detailed reviews have been sent as separate replies to patches 2 and 3.
> 
> Stefan, any feedback?
sorry for the delay, I just posted v2:
https://lore.kernel.org/linux-rdma/cover.1797450146.git.metze@samba.org/

It has three patches now:

   - Patch 1 reverts ba88a28b47a7 ("RDMA/core: Force disconnect if
     DREP and DREQ fail"), as Chuck suggested in the linux-nfs thread.
     It doesn't depend on anything else, so please take it for
     rdma-rc, then v7.4 doesn't ship the regression RPC/RDMA hit.

   - Patch 2 is for rdma-next: it reports a DREQ that can't be sent as
     IB_CM_DREQ_ERROR in ib_cm, which rdma_cm turns into
     RDMA_CM_EVENT_DISCONNECTED, so the event comes in order with the
     other events of the cm_id and only for a connection that was
     established in ib_cm. It replaces Ammar's patch.

   - Patch 3 is a cleanup for rdma-next only, split out of patch 2 so
     that its stable backport stays small.

The v1 patches that let rdma_disconnect() abort a connection that is
still being set up will come as a separate series after v7.5-rc1,
with Sashiko's findings for them addressed and with preparations for
srpt, rtrs and srp. The cma part depends on "xprtrdma: Wake connect
worker on device removal" from Li Xiasong, which isn't in linux-next
yet, and I'll post the iWarp part on top of it.

Thanks!
metze
