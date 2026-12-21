Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797835426;
	b=Yk8A+Gd/jmKdaUqlOOFwpyfVzfnNA4yjgnay7hhazRR85OrQuqcAFQZSTjR4zUuzR+pS
	 vekjEosvXpKkaRyXEUE61NCnS224cyEXsoRSvWLrbiJPcGLCGQ8GdAlYb96bih3CWwIuj
	 kPBTmZKn7/VratkWhgiRNGMqTsNDE/XgRQIiOsal8O7Xdb/nofvCVO3evH6NxibNJnS8B
	 N4zClQAn6KFuuSG+ZRrx1GG1ELv0FhUd/4ckFwIDxxQplC3KYlJR+I82oUPNTzDlt7Z5i
	 TWvImDKnrKQJzcj/t9RU7zLMs/k6kTB03oECHGIpIw8N51skKN9Pv9UZVamHegeyitw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797835426;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=JEsxRZ/Ow1+V1UyzXo1Zh89tKBhM7aU2bhK91+D2IRYW6VrADpeTKhAayiB5WwxDKaLP
	 KXh7Mw/KVSBZ9Mt9xjpqFW6BeXCd9v4QHKGL0CRvuBol9Fkc/6Z2hFa+j08Apy5SYKHDd
	 gp79hvhi/NfhXGb+iVYo8jGM8lEGS3nzkNn50tiZBCPZ9nDxhtOY6tepuJefRKMlqPvXV
	 mKUhYt9y5h017Dwi3R3DolP+GlB7Sy4RPEDoZiGrPFemsbN1/QZIX3JFypmv9Rmi2xD8F
	 C/8BKQ0ydXnltimdHKggSFzTCTsdrTNYTvErfF/oDfCT/xpehtZiHOiiy37U+MY82Yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="k9a8ymN/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58C64606A31A;
	Mon, 21 Dec 2026 06:43:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k9a8ymN/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 434401F000D9;
	Mon, 21 Dec 2026 06:43:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797835426;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=k9a8ymN/wj0pu3xm+FFsafezk+o6UlDLuc2yJWV98snQKtwkYkabqe5OMNDVaFlNJ
	 Z6s+kRUA8OxNMjA8UC3nROzoAu9HBN2H0zAaMmJ9N2yvCj6m+wAuuwJxXtjuMDJQXM
	 mnHYt3PD43xNqfOIWmPSZ/e74zcm0p+deT6vuwTYh6xxhQn45QRAwXA/yu7aNdYzJF
	 XkWw6NLM74Pz8vC9jgKLrOjEsP5xWdKTETzjA8nlaXz4xksDsMbAcaHqCwNV6MF3xm
	 mT3FqOJarUafDAQpvJN7VdQxDwhVlDqPW4ZQRc64R+dvBn0ZrmFV3dF+K1JLL0HvfS
	 elDCxOAB38VTw==
From: netdev-bot+sinfo@kernel.org
To: Tariq Toukan <tariqt@nvidia.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, netdev@vger.kernel.org,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Ben Ben-Ishay <benishay@nvidia.com>, Cosmin Ratiu <cratiu@nvidia.com>,
 Gal Pressman <gal@nvidia.com>, Khalid Manaa <khalidm@nvidia.com>,
 Leon Romanovsky <leon@kernel.org>, linux-rdma@vger.kernel.org,
 Mark Bloch <mbloch@nvidia.com>, Saeed Mahameed <saeedm@nvidia.com>
Subject: 
 Re: [PATCH net] net/mlx5e: kTLS, Count decrypted packets merged by HW GRO
Date: Mon, 21 Dec 2026 06:43:44 +0000
Message-ID: <179783542482.382735.16566985174537419469@kernel.org>
In-Reply-To: <20261221063812.2993330-1-tariqt@nvidia.com>
References: <20261221063812.2993330-1-tariqt@nvidia.com>
Auto-Submitted: auto-generated
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

 - How the issue was discovered, e.g. hit in production, hit during
   development, syzbot report, manual code inspection, LLM or static
   analysis tool scan.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
