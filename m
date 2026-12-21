Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797848032;
	b=M4L05EMqEiABnadZYD8mlN+zoZTui5g23+fFFAp2PgPA9FMMXlw7EY7eNqp4L0xo7Pmw
	 l99rp6OrcC8Mddgya1/ge0l+vAOk3JI7RzVR4DUW81gt1n6gaVdVt2OnZ4sG5Z3xNtV0y
	 OwAAOTUIcJisBXZq1sirFJSZ5Qd0uUf47vkZjO92Y4iLHUSyVXc0rJERRZVQTW5QviZOW
	 CkqXjkVvuQFadW6eg1BbA23KO0nglDD72B2CGbAcdPX8TIR9nwlmv4wBbrwFliTFO0GMx
	 P1fAjLxGeCKmT6JIzmC0h0C7NacL+/DG5tWHIywJxmM/L0J/J/Cr0aOn15CkSkzOT5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797848032;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=HVM/BCcGdWzrNASsdmbFr/5g891b3tWUiMRom3Wnh/mDFTaQfSjtFg2EJGz2v9O6NfC3
	 ZWB6cQaS/66jws+3BY51HnNNbbJO/Q5Htq+J/YPSJ/Un/zzd8AgPb2EpTAD2NwLUtlent
	 TY8lm2KA59SdRHPRwfSdJgA2I/YCaZYLEWsxmd6O2WMFUCiYd01nYSZqu3JpHwnXFhLRc
	 3sMbQLTlPouoUfsslfppgMKjepKxsiTrq61/VaUfB4fmeWr8A0W/FcZxEqAxlPwgyIjCP
	 eLWAwut8tT2lEmQgZ/WSnKP+g4p0wHUv4MhUCYooAqfowh6DVfPGVogTq7KdoeLe6ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mPyJjjQL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7452606A31A;
	Mon, 21 Dec 2026 10:13:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mPyJjjQL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 95C181F000DA;
	Mon, 21 Dec 2026 10:13:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797848032;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mPyJjjQLHiC/iWiWJA0Q8JKnKZP/OG2qw04d+lwIsK3slmL+uq8EoDlLqQaNcmbKS
	 Cnat0PxvuDdAGb7kqx3Z5DNl9Gygz+Osu4Xu9ft5DJIHmjYlQS1z/QeASluypOMHHd
	 Q6x3mLh8bTHyiJTDsgf/4nM1ek7XyqMQuXJJ4l4T5gyrEB+bWXkPUjmH16mZIssW3N
	 iGp9iB1BGaA5XxpXXxUviccM49OsC6PIjsMXGTMI+V1yetjrm4fGNGKx+W4VZCwnV3
	 K++whJEktpZrWnkp8cxzBN82pPqYVF0C87KaMCqELx+AbncQUWmewzTjEB1peoxOVy
	 2vgppcPCUuCeQ==
From: netdev-bot+sinfo@kernel.org
To: Tariq Toukan <tariqt@nvidia.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, netdev@vger.kernel.org,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Akiva Goldberger <agoldberger@nvidia.com>, Gal Pressman <gal@nvidia.com>,
 Leon Romanovsky <leon@kernel.org>, linux-rdma@vger.kernel.org,
 Mark Bloch <mbloch@nvidia.com>, Saeed Mahameed <saeedm@nvidia.com>,
 Shay Drory <shayd@nvidia.com>
Subject: Re: [PATCH net] net/mlx5: SD, probe the primary's eth adev only once
Date: Mon, 21 Dec 2026 10:13:51 +0000
Message-ID: <179784803114.382735.10188420850074791402@kernel.org>
In-Reply-To: <20261221100800.3192090-1-tariqt@nvidia.com>
References: <20261221100800.3192090-1-tariqt@nvidia.com>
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

 - Whether the issue was actually triggered, or is only theoretical
   (e.g. found by LLM and not proven at runtime). If it was triggered
   please include the symptoms, like the stack trace or kernel messages.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
