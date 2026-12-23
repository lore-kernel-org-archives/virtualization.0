Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798052993;
	b=zd3ejR6GiKlFlCKE4aSRlknblUaRagGSZ1gNPaG1x72vKCDtdR+Purffmoqfgc/b+sda
	 QdS7KMqKTKhh2Wj7mOBVrG66Xjwem7Cbx4N2T+98Q4pE7bTDUT4loTc6tsiS2Umga4QcE
	 xU80P15l1nMclM6E9x6xu+MhvuB2V0LciH1iVTfaJYdM8Lyedu3KmJO4jRfLL3PRmQIgU
	 plT2honn62zB3Qr9Y55/j1zjBgLsqIj63/ticpID0JyrkY/4BT+aLwwDWnXbM3qhHESR2
	 qp+JqO1VnMJkKVsKuWqOoG7iFXVAp3rKWHP9TrRdvKk/A11Q3DPSSmyd+Q3xmJi4mgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798052993;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=OjXymyx7/K5XXdj83pEl+HDDxZkBda+fIqZ2myp+ao41UyQXVx+igLnWKl5qOzadbefR
	 t4TrB2b/EqZHKr6TL2TlV5KQuaX/M8aiTz8iQZYqJ2i4orSpKQpAGfG08Xow+RI/1ljLn
	 PRYlp54pMrekRl7gT71xCANzwcm89H+wMQ3yzmgxv9qSHQ0nO7t8TxJLcL6Su4utqphs2
	 mjd3lFNoNjCcpRH5L91iuLwbf0O+72bvdWV+IjEkFwqBUFdEsTCthU+9OApyQMp06rEVp
	 /3ivKxYYdS2gj56CIz+3Pj5dJkl2TVL4C0eHQgf/E8PVZK7iIsBFQ9+cL+ke8on0PFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Oo7uWtrV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F173606A31A;
	Wed, 23 Dec 2026 19:09:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Oo7uWtrV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3DAB51F000DD;
	Wed, 23 Dec 2026 19:09:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798052992;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Oo7uWtrVMneAsuoHBkUHE7+iiQjtXh+flBsL4QTzrkbU6YFwPonTt15k7XM8Vix7A
	 powX7QMIOeP2N27LHLw3mVDuwXL1nkXSH0MDAflM09ppPwwQlaW1ExonWi5d3zWF1W
	 zkAWbQvC4RTVGhfmcMrxirS7ATDTf/mvgDHwe+yNGIDUQjXDYqaHZ9z41Pmhl2cbaO
	 +nDLrVRouDQ1UjqxsCZO45vZJA6rXHLowHKiZX4k2Mv/SQ5x9mKcCgE5k45kkLR5G5
	 9tl4tHMdNr9969Fh21BXFyyp38l3D27tZL0KUnwbhs2iJh9em9S3FONu1tVrf1nlPt
	 z1BiHWYI+1zlw==
From: netdev-bot+sinfo@kernel.org
To: Xiang Mei <xmei5@asu.edu>
Cc: "Michael S . Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>,
 Eugenio =?utf-8?q?P=C3=A9rez?= <eperezma@redhat.com>,
 Xuan Zhuo <xuanzhuo@linux.alibaba.com>, netdev@vger.kernel.org,
 virtualization@lists.linux.dev, linux-kernel@vger.kernel.org,
 co+f9eeccae9ffdde11@bugs.sh, stable@vger.kernel.org
Subject: Re: [PATCH net] net: virtio: fix out-of-bounds read in
 virtio_net_hdr_tnl_to_skb()
Date: Wed, 23 Dec 2026 19:09:51 +0000
Message-ID: <179805299173.3287.4822257327324137465@kernel.org>
In-Reply-To: <20261223190548.3010183-1-xmei5@asu.edu>
References: <20261223190548.3010183-1-xmei5@asu.edu>
Auto-Submitted: auto-generated
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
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
