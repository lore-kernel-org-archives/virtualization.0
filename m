Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502810;
	b=DlKZ4c+Sp22D+wLXOaxHhTMwFTH4PObZuEv0PvqVGFjBcjCF6J83TPpLiuH87nNphXDb
	 iwiJGxeT63hNFNgm2Zxh/a5P3etGVHRVIKWAGvVnPKMNxgnGt/U00jj2AFg5VqgMUEAdc
	 3ZQ/jqjjaduP3puXvYWMeMJi+HbL9VHYGM+TrTgi4QrnOzOxMst88Lm6ACBuwuIArKYCI
	 RYfZ+bgd1UsKRt/xRQsE936zTH92bSWPncAY23C5kO5baaw2k5Sbl1/ViRWc6hQS6lxuk
	 Q9RBLbgOnfOC/53uFLvpsCPvCNWg2aa39yf+KQed14BsZ/FCPC0zBc7T/1/LLvk4ogw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502810;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=K9lP0/gU5RycJptyIiskKudhgEbmiU8S5E82HEvKrus=;
	b=hcMiurozhsl0ksiFDR4K1Ipx9cby3aah/eZ8fGpYHC16F6ooG4IFo1esVg+hRXtLf70M
	 Jzr7I3T/5ZFAAF66wwiZmtng0z+5Yl+V4+BKRvI2fpKObXTEQcnC482eZCnXxxK8Ox9W4
	 qpA9JDi1MwWCgu98A9ayJD48DhWg9q0fw3RXGbVqrxVQ/JI/D5TCXrr40o32ztWmTbwjZ
	 aPK7FiTJLmjJxWCnuxvCe3ZIkQKFudVDTVaxH9rGt9ewHnJqo3lrvLUpjxJVetiGt00Ar
	 KmSlMsZgGO+wK9XMAhNN7tpcwcP5uL8bZ47N0sj+tefk7Nl5SsCImhRjzhcayEc0tnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="EF9O8M4/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C501606A693;
	Thu, 17 Dec 2026 10:20:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EF9O8M4/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B1D6E1F00936;
	Thu, 17 Dec 2026 10:20:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797502809;
	bh=K9lP0/gU5RycJptyIiskKudhgEbmiU8S5E82HEvKrus=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EF9O8M4/36Xqecazx8mn4ubS/fTZs+MX7yS5AbTwWMAWNaoaHyQcjjR+5uiQsCrX4
	 So3kMPLSpDeBMBT1LdrxpRtnj6/NutKnJiTKKcRFP2ydrdRz3a/rvE5/9tFOk/eNfg
	 IUpzmdA7rT0sI44cgSqC7KZtFADinU84H2z8o+cETHHhLjCKEdgwV31ecyQTfr6566
	 /moK/3biL404d1ixTj6Bco2pp6cFaK1cIJDLphVd1FKlTNq44OlC3z2NVjWZASM5uc
	 c68MzEY2fqyq06IWLchpW+yXsQVSRXxmOQV8RM/6Knc1h3pG33tw29rEi2kJyeLbbY
	 Ac/Q0lFvRWJtA==
Message-ID: <sashiko-outbox-275001@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 29/40] nitro_enclaves: Report the device's info
 notification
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
In-Reply-To: <8926b8ea5b6600c8c8d6551c0d6333c708541ed9.1797067768.git.graf@amazon.com>
References: <cover.1797062402.git.graf@amazon.com>
 <8926b8ea5b6600c8c8d6551c0d6333c708541ed9.1797067768.git.graf@amazon.com>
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
Date: Thu, 17 Dec 2026 10:20:08 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] nitro_enclaves: stale mux bitmap bits not cleared in
  ne_enclave_free_slot()
--

commit 460bbd4ba01a235a2d076d04cbaa4ffb4a63eea7
Author: Alexander Graf <graf@amazon.com>

nitro_enclaves: Report the device's info notification

This commit reports the info_notify_index field from SLOT_ADD_DEVICE in
the NE_ADD_DEVICE ioctl response and allows binding an eventfd to it via
NE_SET_NOTIFY_EVENTFD.

> diff --git a/drivers/virt/nitro_enclaves/ne_misc_dev.c b/drivers/virt/nit=
ro_enclaves/ne_misc_dev.c
> index 5281b9d3ae2ca..4259dcf154f08 100644
> --- a/drivers/virt/nitro_enclaves/ne_misc_dev.c
> +++ b/drivers/virt/nitro_enclaves/ne_misc_dev.c

[ ... ]

> @@ -5138,8 +5142,10 @@ static int ne_add_device_ioctl(struct ne_enclave *=
ne_enclave,
>  	}
> =20
>  	args->device_uid =3D cmd_reply.add_device.device_uid;
> +	args->info_notify_index =3D cmd_reply.add_device.info_notify_index;
> =20
>  	dev->num_vqs =3D args->num_vqs;
> +	dev->info_notify_index =3D args->info_notify_index;
>  	list_add(&dev->list_entry, &ne_enclave->devices);
>  	dev =3D NULL;

[Severity: Medium]
Can an unbound info_notify_index leave a stale bit set in the multiplexer
bitmap across SLOT_FREE?

Legacy NE_ADD_DEVICE callers whose argument ends at vq_info never receive
info_notify_index and never bind it, so it has no entry in
ne_enclave->notify_bindings.  When the enclave updates the device's info
page, ne_mux_scan() leaves that unbound bit set in the vector bitmap.

On teardown, ne_enclave_free_slot() only calls ne_mux_drop_bit() for
entries in ne_enclave->notify_bindings, not for unbound indices in
ne_enclave->devices (both dev->info_notify_index and dev->notify_index[]).

Once SLOT_FREE allows the device to reissue that notify index to another
enclave, ne_set_notify_eventfd() consumes the leftover bit and delivers a
spurious eventfd_signal().

Should ne_enclave_free_slot() also drop the bitmap bits for all device
notify indices on ne_enclave->devices before sending SLOT_FREE?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797062402.gi=
t.graf@amazon.com?part=3D29
