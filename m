Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797339358;
	b=VxRwhpwfdxyW3IIaHwfBhMXTc8ice7ZGop9h7z7aBjexOvFVjsBCSItBgZrrwbxA9JVL
	 sbIE39EO8m2yk1PhCAF24a/F1OFn2GXkWWhhH67DS8x0tyrSmYA3uZCK3NqXGiCKseUhQ
	 m+yD3u2Sp7YhR8sOtxeQII6HLqhlbeyFnHq5YWYCF3T+xa30bJLs3UV8oEyGxcxXYO4rp
	 D+jXFsxlkokwVUCMfCPBB/d4OJgZR2sCkm1XQEtXth8dNNljfXSaUkzQhx744SA+SZ3lP
	 Sw1VPFLVvQogZ2FXrlX/MR6nEeHe5rF85jRrKnLoJ/KV9D9TqVyc1fwT6cM92bJFKxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797339358;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=dJ2TmcPbzm0dvAouk46dd7zg4/3RsX05tETGLK1ZaDI=;
	b=vIlLx2A7+UoKH9aDnfPdUL0YLFT73uvHZHv4vFRv/N+traquN6dbocpor74+WoShAu0z
	 XgcO2Tw/74OTpmxtMYu64Rruoo1VyWjyTGJhLVd1Vikwt8cGcSedAJBw9AKl1L3LA1R4x
	 BM++Mb+SJ8KTghfsr2jmvgzbBh/OFSGBf+JWHwGP+MqrLWMzXAjU2QovTzL3IzfqrE3Qy
	 MkgLnNYi2/JW5KED/wnGuOP6hwcekW0unt2TuFUGWiZeh2p74oaQv1ClP5Uww/iwzeF0G
	 WDMGORq+1kJnd/U//TeCwsZ3DJGAaoAV3Vqf6/qtu65+1/QJikl/6I44Zr92/NVp8SQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jbmAoYKS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15291606A322;
	Tue, 15 Dec 2026 12:55:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jbmAoYKS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0FC9B1F00936;
	Tue, 15 Dec 2026 12:55:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797339357;
	bh=dJ2TmcPbzm0dvAouk46dd7zg4/3RsX05tETGLK1ZaDI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=jbmAoYKS/3YV5SZNLYfWNuACy08XXpZjzyY+bRJVFFwCR3sQ21hmdzRsHfJE0lrw+
	 U8qF7D1nSxJ3CQFhXezmAkymU1LQDa1rBVlgIFIjkeoLR8bW7LpGLKFMbol8AyKbe5
	 g95PQH+wqnInUHgg8yQTZewzbQH+vdSq2N5G+D/fl3GLFFXIIGbnApQdrBab7DydoI
	 SCn+8H388AeivmP9zWayBVhPaXslv5fHwUllVwhCVbD8wuSFwZWNHxA9FJlGM34yiO
	 SzQFTReGTL+gAtqsGVRHsH+dP5LTMCMaXdIZvVEltFNiXLP/8keowj+uUO/i6PkvJi
	 T6AvXsg6zN9cQ==
Date: Tue, 15 Dec 2026 13:55:53 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: Viresh Kumar <viresh.kumar@linaro.org>
Cc: "Michael S. Tsirkin" <mst@redhat.com>, 
	Yuho Choi <oss.patchbox@gmail.com>, "Chen, Jian Jun" <jian.jun.chen@intel.com>, 
	Vincent Whitchurch <vincent.whitchurch@axis.com>, linux-i2c@vger.kernel.org, virtualization@lists.linux.dev, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v1] Revert "i2c: virtio: Avoid hang by using
 interruptible completion wait"
Message-ID: <ayE3nCiZs-drOrci@zenone.zhora.eu>
References: <20260922050251.403857-1-oss.patchbox@gmail.com>
 <20260922011619-mutt-send-email-mst@kernel.org>
 <arWHzKEfy6HKMZr1@zenone.zhora.eu>
 <CAKohponsF=v6SpMP_kRvr5ZtAjra7mgWpsPNSV6adUud=v8N2A@mail.gmail.com>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAKohponsF=v6SpMP_kRvr5ZtAjra7mgWpsPNSV6adUud=v8N2A@mail.gmail.com>

Hi Viresh,

On Tue, Dec 15, 2026 at 10:39:42AM +0530, Viresh Kumar wrote:
> On Fri, 25 Sept 2026 at 01:58, Andi Shyti <andi.shyti@kernel.org> wrote:
> >
> > Viresh, can I have a comment from you here, please?
> 
> Lets merge this first. I was hoping to get a better solution but
> that's fine for now.
> 
> Acked-by: Viresh Kumar <viresh.kumar@linaro.org>

let's get back to this topic after the merge window.

As of now I'm applying this patch to i2c/i2c-fixes.

Thanks,
Andi
