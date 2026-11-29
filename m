Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795946133;
	b=J0nq0a7FetySaCPBw0RI2cg3XgYnBKny2qcuGISruokz0mk++IuHLFT+VydA+db19fKw
	 VGPlvOXzX4C+TVjaM29EotTIlAmCRs1himLRGLYD2Ujc3ydGcicD5OuVCooBqb99LOdtB
	 B7PJ3tDgap0mYBo46i2H4VHCkfNEB8j2zp6tSB2c53dv7/jP4v/uWjMMh3oTqOy/Xx99i
	 U5WF/wNNeaJIn5zXwWhJ5C1aYaXrrBQlcSBBayumV6jR4j/5BHFbSRMXIhBV8gS1wkEoH
	 NPKv7ZvxPf370Uer27xzHhGhkr7AfNtZ4yGPm2YEH3+gZWKz4GnDHYVzvPiPRWBVeUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795946133;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=LMz2YIv4QM+RkGiWVq25tIaPgyGAwYex2a/lKh/VQ7I=;
	b=V5G3/L710k3e9LhxM74vS/AO7dznCol6XqMeqbFyLH+jx1BRcvs+VkpAIX6iHc5YlWKA
	 YoboAXyc0uGhbo9rzJiJwIXKHX1UTqd18uTatB6nKQEchIiFBZvpHygy90pIxrbB13MkX
	 BQbNs5Ds4lV10P6cs0DHotVAXXnvP4W4cNY15JZS4vxsMQhqVsLJcX9Uwlbm9IsVgh8s5
	 1StgT/ETr/GZOEOCDQptJCnqrDeuQ0F0VoqNh56XJ0wtsYooL2baKWEsiG5NHC0erVtKO
	 lWbHfzSe0KQjPS541w2fgtaQZpoGuB+Rgd6KVgXPAd10fLsPnSn0GBX81znJSTf/70w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=niSiZb4F;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02E29606A31C;
	Sun, 29 Nov 2026 09:55:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=niSiZb4F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 979201F000C1;
	Sun, 29 Nov 2026 09:55:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795946132;
	bh=LMz2YIv4QM+RkGiWVq25tIaPgyGAwYex2a/lKh/VQ7I=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=niSiZb4F6BM11ono9W2DItvMA+YcTkfJIwGKaVfU7f6y2MV28s7skzxG5CeyX3E5F
	 LluoSoDZp4efK89gsf8c9WuetwumAzQL4e46jyLwCskxYvg88LbkDlqa9Jzf2bpK/o
	 qZ/NmNLmdnT4YAWcoD6bxe4vxhHXUAnpJdDMejqUWfB6x9t0j2M2UgVRa0R3nTaWIj
	 FrQcamIdtD7fTQhRW1UhT8NDnnx4x1bRw2XJjprB/zxXKWAaJIGYO/j3VCyM2pxlue
	 JJlJfCGUqkBb+82W/8pYc4zv66QhFDulBOD5ke+FZCvnOuImz6qETh36THh6ATs3Zl
	 m9HTXZISTEvvg==
Date: Sun, 29 Nov 2026 10:55:28 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Cc: "Michael S. Tsirkin" <mst@redhat.com>, 
	Jason Wang <jasowangio@gmail.com>, Eugenio =?utf-8?B?UMOpcmV6?= <eperezma@redhat.com>, 
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Dmitry Baryshkov <lumag@kernel.org>, Flemin Jose <flemin.jose@oss.qualcomm.com>, 
	linux-arm-msm@vger.kernel.org, virtualization@lists.linux.dev, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/3] dt-bindings: virtio: Add Qualcomm DCP transport
Message-ID: <20261129-spry-meticulous-anaconda-3ad018@quoll>
References: <20261126-jshekhar-qcom-virtio-dcp-v1-0-7b49bda74916@oss.qualcomm.com>
 <20261126-jshekhar-qcom-virtio-dcp-v1-1-7b49bda74916@oss.qualcomm.com>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261126-jshekhar-qcom-virtio-dcp-v1-1-7b49bda74916@oss.qualcomm.com>

On Thu, Nov 26, 2026 at 11:53:59AM +0530, Jayant Shekhar wrote:
> +maintainers:
> +  - Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
> +
> +description: |
> +  Qualcomm DCP VirtIO transport. The IPCC power-notify channel and
> +  associated interrupts are required before the transport can access its
> +  MMIO registers. This is a Qualcomm-specific transport and must not use the
> +  generic virtio-mmio driver. The DCP VirtIO function is described as a child
> +  node and is assigned to the registered VirtIO device by this transport.
> +
> +properties:
> +  compatible:
> +    const: qcom,dcp-virtio

Both this and descripton feels like describing driver.

> +
> +  reg:
> +    maxItems: 1
> +
> +  interrupts-extended:

There is no such syntax. Please use existing sources as an
example/starting point.

> +    minItems: 2
> +    maxItems: 2
> +    description: The VirtIO-MMIO and DCP power-notify interrupts, in that order.
> +
> +  iommus:
> +    maxItems: 1
> +
> +  iommu-ranges:
> +    $ref: /schemas/types.yaml#/definitions/uint32-array
> +    description: |
> +      The firmware-visible IOVA range, specified using the parent bus's
> +      #address-cells followed by its #size-cells. The DCP transport uses two
> +      cells for each, encoding a 64-bit IOVA base followed by a 64-bit range
> +      size.
> +    items:
> +      - description: IOVA base, high cell
> +        $ref: /schemas/types.yaml#/definitions/uint32
> +      - description: IOVA base, low cell
> +        $ref: /schemas/types.yaml#/definitions/uint32
> +      - description: IOVA range size, high cell
> +        $ref: /schemas/types.yaml#/definitions/uint32
> +      - description: IOVA range size, low cell
> +        $ref: /schemas/types.yaml#/definitions/uint32
> +
> +  dma-coherent: true
> +
> +  mboxes:
> +    maxItems: 1
> +
> +  mbox-names:
> +    const: dcp-power-tx
> +
> +  display-subsystem:
> +    $ref: ../display/msm/qcom,dcp.yaml#

1. Need full paths.
2. Fails tests, fails merging.


> +
> +required:
> +  - compatible
> +  - reg
> +  - interrupts-extended
> +  - iommus
> +  - iommu-ranges
> +  - dma-coherent
> +  - mboxes
> +  - mbox-names
> +  - display-subsystem
> +
> +additionalProperties: false
> +
> +examples:
> +  - |
> +    #include <dt-bindings/gpio/gpio.h>
> +    #include <dt-bindings/interrupt-controller/arm-gic.h>
> +    #include <dt-bindings/interrupt-controller/irq.h>
> +    #include <dt-bindings/mailbox/qcom-ipcc.h>
> +
> +    / {

Nope

> +        compatible = "qcom,hawi-mtp", "qcom,hawi";
> +        model = "Qualcomm Technologies, Inc. Hawi MTP";
> +        #address-cells = <2>;
> +        #size-cells = <2>;

No, really. Neither needed nor correct.

> +
> +        virtio@9be8000 {

Not correct, how this can be in top-level?

Best regards,
Krzysztof

