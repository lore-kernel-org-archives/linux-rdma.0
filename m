Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797637915;
	b=T3mdKblDo8uXBTziKIBe7oyd6mWdP8ELc6WFLQsbHZyqZ8gDXlZplcLdI/wVxlXj0iPB
	 eE68Qapn8dFbSEU/BimZzZVoXRR9++5Ahz90w/zfBk5xE+GaAPXwvqG+GYuWoYJZro3Az
	 v9Iv9vIqh9LMEZNQoXsb62X0bPVPC84TEeb2ceL5neC9kuv2I5+BRXirBPwYWtaIyVpic
	 pDbUkzOeKnPLwHKiNEex/iSN82e+jzEI0+pADz2tM70mRXCHjUa/zlVWexcPSt0j8cd2g
	 oE0gKf2d3wgZTxpTLT/Pzls4PMB1/WHiqve2sSbop99xwPoMrTUtRwWVV/DzBbse6tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797637915;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=iqD9n+kawuwm7/SPYDs7DKwmz+fUxIMbiZ5pnOBZL5k=;
	b=IQ1oJuxCLG4Soxg115RlOQNgNvuNI5gqiXES4VJxaLpqNwBs2/fonelrzSAA/yChJvus
	 0MBE97zPt/PBLI9HVDzvsTcZNBe5KbIvHZJqKfKG0J5eeTCjD5Ng87t7WftCaDluFydRq
	 /QrHVaKJIuWYgHK7/MY0cPzyMFpiiEMO9B+xj7IFAn89HtvcFVQVD9dJsuZ/6OkRiIEka
	 gXAOAjSYSv9ycBa32BEQkT/+k9LtshDeg+UW99I8PoaG4lvCOq/7Jlf5qvkliNMiuMQEK
	 WFxbt/GrPhc86Lsla4WZkrjGtUlAa4OAVQ/1ceUEmjFANOqDttDQXdpACy/lL5VDwYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hhGnNgjg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EDE4606A32D;
	Fri, 18 Dec 2026 23:51:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hhGnNgjg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2E72A1F008B0;
	Fri, 18 Dec 2026 23:51:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797637914;
	bh=iqD9n+kawuwm7/SPYDs7DKwmz+fUxIMbiZ5pnOBZL5k=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=hhGnNgjgxca19FijAXxA2PtITPkkeLm38lLXlQn5ve7oOqXRhOh/dG2ERZMde5C5O
	 TcN5bK/c7iMTCqYAEGjfnmI+c2gTixteMLJdRYe2B+TIvF3vLoV5OUmDtXS/E8arKD
	 tBecWxmaCN/E30ktLclf3rdgNYVneTDg8oeQu5yXUEco+o4QIVv6nmeCHlLz5XwnwD
	 PDsRLF68X6rS3oDzUoTYsjr5IHyH1fhfcK+E0OMV261okzAAluInyRoGXsMAVK/jsE
	 H6cpDPeKXi2eVBRXwMf9gn1pcu5eGPUrcBHBSMpkNilBnHF9XmfH603pI0mmV9rBan
	 nZ+O2eAT2wgaw==
Date: Fri, 18 Dec 2026 15:51:53 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Hamza Mahfooz <hamza@kernel.org>
Cc: Willem de Bruijn <willemb@google.com>, netdev-bot+sashiko@kernel.org,
 hamzamahfooz@linux.microsoft.com, netdev@vger.kernel.org,
 haiyangz@microsoft.com, wei.liu@kernel.org, decui@microsoft.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 pabeni@redhat.com, weh@microsoft.com, kotaranov@microsoft.com,
 horms@kernel.org, linux-hyperv@vger.kernel.org, linux-rdma@vger.kernel.org
Subject: Re: [PATCH net-next] net: mana: add UDP segmentation offload
 support
Message-ID: <20261218155153.7ffb7eec@kernel.org>
In-Reply-To: <5a5c8ab8-a2d2-46dc-90d4-7609b2526e25-hamza@kernel.org>
References: <20261130231409.2567518-1-hamzamahfooz@linux.microsoft.com>
	<179633972649.3146.6197822221634880833@kernel.org>
	<axLEffyjtC1WK3H3@linuxonhyperv3.guj3yctzbm1etfxqx2vob5hsef.xx.internal.cloudapp.net>
	<willemb.26f7b5c35a3c1@google.com>
	<5a5c8ab8-a2d2-46dc-90d4-7609b2526e25-hamza@kernel.org>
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

On Fri, 18 Dec 2026 17:49:47 -0500 Hamza Mahfooz wrote:
> The prerequisite fix is in the net tree now (i.e. commit 288e79bb9b33
> ("net: mana: use software GSO for skbs that the hardware can't segment")).
> 
> Hamza
> 
> pw-bot: new

Not how it works. You need to repost, and in this case after new year
once net-next is open again.

Prrety sure you don't have pw-bot: new permissions so if you revived
this patch in patchwork manually please be advised that if you ever
do that again you'll get a ban. Please read the docs. 
