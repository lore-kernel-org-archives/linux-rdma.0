Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798666785;
	b=E2dL4RP0N2gZAOPTYah27OzfoKsI85zJnzz1MYSGk59xFy36gOt1EuJ/+ho+3CR08ngC
	 1PrUKt05946lUprYUnCZoAEofRV8U3NcjI4kw6QJVQ+bo5TWWP2n/zByV5Qdm+FnZJAVf
	 6XiaRhQ37YXZXd4ukPO5e8ciakghzssZi8B2qa0TFuylm3dSHMcaV56r8FhGf8NxBi5UB
	 tplncdNpQqPHPzBHH/+FUawFmoMyReqTT1cQqIiaUO2TJuSoLy6Q0oRZlFwkh0UKSG3yF
	 FnyQKx9WyE9W83BcEOtoGnRj34iriyiNa1/24jGWXiLjgp28QvogZ/LLt1F3+pV7qBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798666785;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	b=GpnKMm5oTVJ6EcEfUU+P4EUcUngfdtSUsDvjoyEmqp4CPn3sxpcL+X3x+0UBibG/ABm6
	 OGL52LguJG7ZICMUo631xBVmfadXetog8+Pj8Kh2jrIbPzsQaR/in4nE6rZ5ClRnNwgrf
	 Htwtok0T3/PZoiMqf0qzZQZ2JQiWAhf1VWtwShvKxnhEaNAprcM0hShDH/6gilEFckhUY
	 ScHRkUkCOM+1VLw/1QFBzd1lNNWvlZHlAt6hOOHsLHtiTz7i2GSTrU/H5fuTgfsX6QJra
	 uUTj6O68qAjBtk81mH31Rikp3aRWzarfVl2UYm+xxAPPQzvSmXSYxao9G1MM7qjDoWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bvul2LHn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB3DD606A31F;
	Wed, 30 Dec 2026 21:39:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bvul2LHn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A7CB1F000DB;
	Wed, 30 Dec 2026 21:39:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798666785;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Bvul2LHnApVSAWZdhBl9KMlqI17qFSB66XWoOGr/Cgmgdd3Isdgsz9AzPIVUt5Mk/
	 vv37IWHzN9DFiUE+FiT1D6MeDZGBtTly1/NH1P9U8Nr+6IJk5BAXg1RaSYsYCiAc5w
	 o9bAZnHSMccgmDuidZmJ+lf8uRrjC4GlHC1cq9jXfIaqdlw/etRiOp5Glk6AjkabBb
	 b9bJLHgpy9E7mUh0uPlYe+VsGjFrPhSyVFPzPIhv7SJeNwmRK9CKMOdqMdtDVENVT5
	 Rijq+nSgZzYFmUNke2iXyNzP2KjbzjlqKlD03et+xcKimFRKIr6VYkjieoqQ3YTlJN
	 z8g0HF8x+wcmw==
From: netdev-bot+sinfo@kernel.org
To: Tariq Toukan <tariqt@nvidia.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, netdev@vger.kernel.org,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Carolina Jubran <cjubran@nvidia.com>, Cosmin Ratiu <cratiu@nvidia.com>,
 Gal Pressman <gal@nvidia.com>, Jiri Pirko <jiri@nvidia.com>,
 Jiri Pirko <jiri@resnulli.us>, Jonathan Corbet <corbet@lwn.net>,
 Leon Romanovsky <leon@kernel.org>, linux-doc@vger.kernel.org,
 linux-rdma@vger.kernel.org, Mark Bloch <mbloch@nvidia.com>,
 Randy Dunlap <rdunlap@infradead.org>, Saeed Mahameed <saeedm@nvidia.com>,
 Shuah Khan <skhan@linuxfoundation.org>, Simon Horman <horms@kernel.org>
Subject: Re: [PATCH net V3 0/3] devlink: Shared devlink locking fixes
Date: Wed, 30 Dec 2026 21:39:43 +0000
Message-ID: <179866678394.3287.9592749435328220201@kernel.org>
In-Reply-To: <20261230213327.2076142-1-tariqt@nvidia.com>
References: <20261230213327.2076142-1-tariqt@nvidia.com>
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
