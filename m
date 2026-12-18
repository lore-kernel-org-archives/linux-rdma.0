Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797610682;
	b=BLcOdkNdrAi8NxBW08lzq1G1141CnXK1q6By3WBzMnb4u6tUJuCip2A3N6/ItinNdfss
	 ATr0587VLtuECmpYBt/1byXZ2SIOeOkogIbJHoYf0/2VWK16ygKZOPmcEgg4VDtRPfVeb
	 iNGjaLFDWTj3HfL2dWGq7SzR8AKFwWtLQCa0xBN1e+XuUNWkrlBQX0EPeJU0dQ+tVYgIc
	 ItFKsQF75QHDg7VYpKS1RyGlzBWHO7PEdSLN0xdwjIRJdU4iOPx8mlGjiw+c/MCEjrjC/
	 8hb6hc4q2nxBFMS+aTPZx1rC4MTYmF154Q7e44uA+SDzCLCyo7b1Tq20PW+0m+0eL/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797610682;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=eMBw3c7FZvxn6bRKHmy0ktCepHHix22XFlUilpfLckgNsVNJmj3yxWLVTmowjKyg0HTh
	 YpVW5QZ5OUKc1L1DbYDcx+el9WsEKQLro6i0SiZwCUAmf0HgxUtkN4FIme1Ul9UB/3A0H
	 TLgiWTMpOrIN/LP9udUKjQ9AqYkraH6eJtcUxmfCADkDw6Ijbpl1dQC7wihznFKI69AVj
	 3zwBvnwBSeveroKC77C7xcWE/FavoRoR0Mf624JaOuxUcdw4AO4WpLsUZkNNP72BPS/f/
	 Ye6zyTILvOxOiQ2z/GjuFu0aWzR5hpYuMMBSmVJzljO9aPGSNkBhB3Z6k5aljnVx9bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WsXi1UGB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64016606A32D;
	Fri, 18 Dec 2026 16:18:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WsXi1UGB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD1FD1F000DB;
	Fri, 18 Dec 2026 16:18:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797610682;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WsXi1UGBscuynAtllO1YJmtUcdvzR08rggRXIH05tqUQIbgOCmmFHnZ5n39fhzkBO
	 gIfzd45MKOxpoB1JJxdjigE/U//Z1HkYGoCPUF/ifhtHh+domN4BIBYdkEwcSMKeSL
	 RVMI3Z5TRjYDabI8OmMhWBYXadjnK7TU4C8bproFjw+ictdQFVJ/YVv0TbSnzZ0t9/
	 ViPVw2qWT6gZqdYjtO4lWNh7PvEiCUA1KB1/B3C0z8PLnk0ZU18J2pUUmI7+3owUMr
	 1/L/8rrtSG18gwejcXT/GHVLM3VcZVNljTSIpAWpeCr1/tnO/Y9Pu7k5OKe8sfkz/i
	 Miu++WX2oqVrw==
From: netdev-bot+sinfo@kernel.org
To: Tariq Toukan <tariqt@nvidia.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, netdev@vger.kernel.org,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Carolina Jubran <cjubran@nvidia.com>, Cosmin Ratiu <cratiu@nvidia.com>,
 Dragos Tatulea <dtatulea@nvidia.com>, Gal Pressman <gal@nvidia.com>,
 Jiri Pirko <jiri@nvidia.com>, Jiri Pirko <jiri@resnulli.us>,
 Jonathan Corbet <corbet@lwn.net>, Leon Romanovsky <leon@kernel.org>,
 linux-doc@vger.kernel.org, linux-rdma@vger.kernel.org,
 Mark Bloch <mbloch@nvidia.com>, Randy Dunlap <rdunlap@infradead.org>,
 Saeed Mahameed <saeedm@nvidia.com>, Shuah Khan <skhan@linuxfoundation.org>,
 Simon Horman <horms@kernel.org>
Subject: Re: [PATCH net V2 0/3] devlink: Shared devlink locking fixes
Date: Fri, 18 Dec 2026 16:18:00 +0000
Message-ID: <179761068030.382569.15409815368642713058@kernel.org>
In-Reply-To: <20261218061616.2263829-1-tariqt@nvidia.com>
References: <20261218061616.2263829-1-tariqt@nvidia.com>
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
