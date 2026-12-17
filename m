Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502779;
	b=TvKnW9ACTy34dxZmFdtKs1FQxK2Y42wDmchwCZ9rYYDFcAGINOe2vP4tyYuWDAf3RrzG
	 ELWmU5lP6NS1w9/NJ2z43Ioghsdl8Ofszr8kRuaaJTLxq02hMg6QQn2zCpokinyjFbm4M
	 krdLEuS5ZzsGI60G88t5Vfd75e1hJhuho56UyS8Oko6x101G8UXViXsEQPvGBMo2CJW2s
	 edjmiJMjsXEBgZJmOprz7yN0u+poR2F5P5rBDHctdpJqALHrtStTYb6gQMYKnKg6IO4oC
	 va0fQonzaWEax42mByQf0Ob4b56odqS1xPxfuJxSLlzp40XsgJiBib5Pwx1BIIGKB6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502779;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6Y7oHWM2fJcHVgIa5v3yEFRqRtqBXeNMzILo55XvqVA=;
	b=2udx3Eg8b7d8no6lqhtIdOvzz6o6njLgHGwy5xsXdrBxisnsWUN2oQyMxwciSGfa8Ktc
	 f2i9QlocADKX7eYO2hXCej8MJVyDUemqDx1gMfdI5eeg3CUva6dEI1obFiN8BXy7SOJMn
	 RNixlQ5IkGHXnswk96ECJDcgNZzTCgJmYzqibwnvcAVyHi21GyTH/uTgIpKR1gh/qYor0
	 MBReibNxHiBbCfKbQOmX0nDCfeQdzI0kDwKHDZl4rbTuURE1ehsY9Euul40kOnB8IG5E4
	 q7w5nlTUx2X35pNCnw8v1JnN79yF8EK1U1dpsx6s6lFcuDleZZKcD/oPzq22JlIggzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=epNQJckj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 735B7606A31D;
	Thu, 17 Dec 2026 10:19:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=epNQJckj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EAA3C1F00936;
	Thu, 17 Dec 2026 10:19:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797502779;
	bh=6Y7oHWM2fJcHVgIa5v3yEFRqRtqBXeNMzILo55XvqVA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=epNQJckjMJY73MGkSCEnrzE8bbKQ4c0+ntI46e5TySdwF55TyD1o/r8yB2s0/aJiZ
	 g0y09a1aRCJr5Of87SrnQgi6S30Ss51rq3fo3cv7HvEKQtXFpCahpr/QbksysMpzEe
	 IJMg+Dy23nmEX8Bqjeaaifd6amculVN3frA5SOF656BIiBnYr7QWlDcfc/8q5Is7tS
	 djBM+mObclqGkYEym1Ddj/FFv9ynDZn/8C/GVDIfb3NV9HIRgst6Ht+7FNvO4VEG2l
	 66uty4h/XdatE9rPWUIaYa/zWWd8u8y3CZE+eAhOKUlBubZYUc22QfWxix1EqAtVOF
	 6PUSwZ4zej28w==
Message-ID: <sashiko-outbox-274973@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 01/40] nitro_enclaves: Allow the CPU pool to span
 NUMA nodes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexander Graf" <graf@amazon.com>, "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>, "Arnd
 Bergmann" <arnd@arndb.de>
Cc: "The AWS Nitro Enclaves Team" <aws-nitro-enclaves-devel@amazon.com>, "Jonathan
 Corbet" <corbet@lwn.net>, "Shuah Khan" <skhan@linuxfoundation.org>, "Randy
 Dunlap" <rdunlap@infradead.org>, "Marek Szyprowski" <m.szyprowski@samsung.com>, "Robin
 Murphy" <robin.murphy@arm.com>, "Paolo Bonzini" <pbonzini@redhat.com>, "Stefano
 Garzarella" <sgarzare@redhat.com>, "Stefan Hajnoczi" <stefanha@redhat.com>, "Andrew
 Morton" <akpm@linux-foundation.org>, "David Hildenbrand" <david@kernel.org>, "Mike
 Rapoport" <rppt@kernel.org>, diapop@amazon.com, mancio@amazon.com, mknaust@amazon.com, nh-open-source@amazon.com, kvm@vger.kernel.org, virtualization@lists.linux.dev, linux-mm@kvack.org, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <a9e41994a4e2ea6dc662c31f36bf72236b084723.1797067767.git.graf@amazon.com>
References: <cover.1797062402.git.graf@amazon.com>
 <a9e41994a4e2ea6dc662c31f36bf72236b084723.1797067767.git.graf@amazon.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 10:19:37 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] nitro_enclaves: ne_cpu_pool static init omits .numa_node =3D
  NUMA_NO_NODE
--

commit e6033ad4d21f5c2f32f2ee089997e6b706507180
Author: Alexander Graf <graf@amazon.com>

nitro_enclaves: Allow the CPU pool to span NUMA nodes

This commit allows the Nitro Enclaves CPU pool to span multiple NUMA
nodes, recording each core slot's NUMA node and setting
ne_cpu_pool.numa_node to NUMA_NO_NODE when the pool spans nodes.

> diff --git a/drivers/virt/nitro_enclaves/ne_misc_dev.c b/drivers/virt/nit=
ro_enclaves/ne_misc_dev.c
> index 574439ef67de7..18521e68493bb 100644
> --- a/drivers/virt/nitro_enclaves/ne_misc_dev.c
> +++ b/drivers/virt/nitro_enclaves/ne_misc_dev.c

[ ... ]

> @@ -128,13 +129,27 @@ static const struct kernel_param *ne_cpus_kp;
>   *				from the pool rather than derived from a thread
>   *				count, so a machine whose cores do not all have
>   *				the same number of threads is sized correctly.
> - * @numa_node:			NUMA node of the CPUs in the pool.
> + * @numa_node:			NUMA node of the CPUs in the pool, or
> + *				NUMA_NO_NODE if the pool spans multiple nodes or
> + *				no pool is set up.
> + * @core_nid:			The NUMA node of each core slot, indexed the
> + *				same way as @avail_threads_per_core. Every slot
> + *				holds a core, so every entry names a node. A slot
> + *				keeps its node after its core is handed to an
> + *				enclave, because ne_get_cpu_from_cpu_pool()
> + *				still reads it when it reuses a sibling of that
> + *				core. Read while
> + *				the pool CPUs are still online, before
> + *				ne_setup_cpu_pool() offlines them, because
> + *				cpu_to_node() is not documented to answer for an
> + *				offline CPU.
>   */
>  struct ne_cpu_pool {
>  	cpumask_var_t	*avail_threads_per_core;
>  	struct mutex	mutex;
>  	unsigned int	nr_parent_vm_cores;
>  	int		numa_node;
> +	int		*core_nid;
>  };
> =20
>  static struct ne_cpu_pool ne_cpu_pool =3D {

[Severity: Low]
Should ne_cpu_pool also initialize .numa_node =3D NUMA_NO_NODE?

The static initializer only sets .mutex, leaving numa_node implicitly 0
(a valid NUMA node) from module load until the first pool setup or
detach.  That disagrees with the updated @numa_node comment above and
with ne_detach_cpu_pool(), which resets it to NUMA_NO_NODE.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797062402.gi=
t.graf@amazon.com?part=3D1
