Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161293;
	b=bqq7mkS62qVkt/8z0dmMhd4fbu2D167KKpVabj/90pC7G7Tsmgipp5/eRWD+N/8EuSrX
	 oOE+aHG5O0ExvY4JIrvUf5NcHQQypzojQ1u54hlyioJZr2KoHEipIbT8tk8mKWRmfkgEm
	 Cr2IXWRtdQ9H1OGX6FgDkHcQtDg50DDGVK/bhC8wUjuskNBVNKL0QEezDqN/DBdqBJwd+
	 oI84DCM1iwzPIevdOrOlrD+6bcCJXr0x6Ae8dMp9xtZhXoIF54j1YAQQ4pdhIuNTmevrp
	 Qx4zUqg80Lq/LPORt7hj1qIJjWNC5yHTlFkCQy1KhDfnYgLzAF+NSFXQnMvrW+Fmz8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161293;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=SlaQaxVf6hAfcOGNuv+CFMwn8ZbuMxipKAUbhWMD+Os=;
	b=LWuxXths34U39P1CJmgsTN3QkqTk08s/lRvXhu8GBZquJdHRjuysFuSKwvknWXNHIn0D
	 HmrIYX552olhB8sb4gSVNNfcl+ak4Rv++5xPmbQ+4C5ZKoHSX4BC9Bt1/X/mEdK4tZmRW
	 25OHz4QvwdIKu1xpP39u1oZId7ocljojXSOfjU2aaDq2MIPf3qetD3nqaKE0Kz6TNvfHC
	 3wnGgLS4UDq2uEJx3hdChdsQZ9elnxhDrsjq9phEwFnb/SbEuWdOljZvCch1KPRZzG2ZX
	 EPvE5kGFyaeCS72OoOtunc1BjBPIxd4jXbY/PDXZH7681dIK0N4oK8Zgw0lMvXtG1Eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mnNodkmw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3CD3606A334;
	Sun, 13 Dec 2026 11:28:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mnNodkmw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6BEC71F00936;
	Sun, 13 Dec 2026 11:28:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797161293;
	bh=SlaQaxVf6hAfcOGNuv+CFMwn8ZbuMxipKAUbhWMD+Os=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mnNodkmwPLr0hCJqswc64YLeWKPugnvexgpN1CEx7zhfD/1j6JjbxYoK6TkhrUszo
	 nX+F/52nlsnlnQVhygUk1aBH68LJpeyc7b2omsAowV2lY2t079UIX2UIStRA+X8tF5
	 5qiFRsTpVKTXaFPVGr12MfgznieJupcA68a7yZpK448i595ar0XNnQzQGIQmi9/zUx
	 /sXJJ8iuXqnEJm42Iyi5rsqwTRCT+e0mnnaO0jbd2delTWRUht9C2vimCbZtnlell8
	 dXfM1GWbcqDA4sE9kFI4EPA0AR/7OkBYupXNaa6ZGOo2Lb6NQJ2RwifZzcda8Tj/BS
	 9anJoH+3shQeg==
Message-ID: <sashiko-outbox-266678@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 10/23] nitro_enclaves: Wait for file operations
 before unbinding the PCI device
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexander Graf" <graf@amazon.com>, "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>, "Arnd
 Bergmann" <arnd@arndb.de>
Cc: "The AWS Nitro Enclaves Team" <aws-nitro-enclaves-devel@amazon.com>, "Paolo
 Bonzini" <pbonzini@redhat.com>, "Stefano Garzarella" <sgarzare@redhat.com>, "Stefan
 Hajnoczi" <stefanha@redhat.com>, "Marek Szyprowski" <m.szyprowski@samsung.com>, "Robin
 Murphy" <robin.murphy@arm.com>, "Andrew Morton" <akpm@linux-foundation.org>, "David
 Hildenbrand" <david@kernel.org>, "Mike Rapoport" <rppt@kernel.org>, "Jonathan
 Corbet" <corbet@lwn.net>, "Shuah Khan" <skhan@linuxfoundation.org>, "Randy
 Dunlap" <rdunlap@infradead.org>, diapop@amazon.com, mancio@amazon.com, mknaust@amazon.com, nh-open-source@amazon.com, kvm@vger.kernel.org, virtualization@lists.linux.dev, linux-mm@kvack.org, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <cdc5beb7afe336f43e47b0b6bb67347006d83767.1797067714.git.graf@amazon.com>
References: <cover.1797062400.git.graf@amazon.com>
 <cdc5beb7afe336f43e47b0b6bb67347006d83767.1797067714.git.graf@amazon.com>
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
Date: Sun, 13 Dec 2026 11:28:12 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] nitro_enclaves: uninterruptible down_write() on ne_devs.lock
  risks hung tasks
- [Medium] nitro_enclaves: kernel metadata leak for detached enclaves on
  device removal
- [Medium] nitro_enclaves: ne_devs.lock held across ne_pci_dev_disable()
  on remove
--

commit 183a52a4a53b82a99d74da7ba80d11f2ed303b99
Author: Alexander Graf <graf@amazon.com>

nitro_enclaves: Wait for file operations before unbinding the PCI device

This commit adds ne_devs.lock to synchronize PCI probe/remove/shutdown
against open enclave and misc device file operations, detaches active
enclaves on device removal, and refuses probing a second NE PCI device.

> diff --git a/drivers/virt/nitro_enclaves/ne_misc_dev.c b/drivers/virt/nit=
ro_enclaves/ne_misc_dev.c
> index 93200ad6bf8c9..e170c0a523e6e 100644
> --- a/drivers/virt/nitro_enclaves/ne_misc_dev.c
> +++ b/drivers/virt/nitro_enclaves/ne_misc_dev.c

[ ... ]

> @@ -1610,6 +1647,25 @@ static int ne_enclave_release(struct inode *inode,=
 struct file *file)
>  	if (!ne_enclave->slot_uid)
>  		return 0;
> =20
> +	/*
> +	 * A remove that waits for another release to free its slot keeps
> +	 * this release out for as long, so wait idle.
> +	 */
> +	ne_down_read_idle(&ne_devs.lock);
> +
> +	/*
> +	 * The device the enclave was created on is gone, and with it the only
> +	 * party that can confirm that the slot no longer uses its memory and
> +	 * its CPUs, so the enclave keeps both.
> +	 */
> +	if (ne_enclave->detached) {
> +		rc =3D -ENODEV;
> +
> +		goto unlock_devs;
> +	}

[Severity: Medium]
Does this leak struct ne_enclave and its tracking allocations once the
enclave fd closes?

ne_pci_dev_detach_enclaves() unlinks the enclave from enclaves_list, so
after ne_enclave_release() returns early here nothing references
ne_enclave, threads_per_core and its cpumasks, vcpu_ids, or the
ne_mem_region entries and their pages pointer arrays.

The same leak happens in ne_pci_dev_detach_enclaves() for any enclave
left on enclaves_list after an earlier failed ne_enclave_free_slot().
Freeing these tracking structures while skipping put_page() and CPU pool
return would keep pages pinned and CPUs reserved without leaking metadata.

[ ... ]

> diff --git a/drivers/virt/nitro_enclaves/ne_pci_dev.c b/drivers/virt/nitr=
o_enclaves/ne_pci_dev.c
> index b1ae8a4fdd83c..6cb0b11e217ba 100644
> --- a/drivers/virt/nitro_enclaves/ne_pci_dev.c
> +++ b/drivers/virt/nitro_enclaves/ne_pci_dev.c

[ ... ]

> @@ -682,6 +736,10 @@ static void ne_pci_remove(struct pci_dev *pdev)
>  {
>  	struct ne_pci_dev *ne_pci_dev =3D pci_get_drvdata(pdev);
> =20
> +	down_write(&ne_devs.lock);

[Severity: Medium]
Can down_write(&ne_devs.lock) here trigger hung-task warnings during
enclave teardown?

ne_enclave_release() holds ne_devs.lock for reading across
ne_enclave_free_slot(), where ENCLAVE_STOP and SLOT_FREE can each wait
up to 10 minutes (NE_FREE_TIMEOUT_MSECS).  The same applies to
ne_pci_shutdown() and ne_pci_probe().

Sleeping in TASK_UNINTERRUPTIBLE behind a slow slot free triggers
hung-task warnings past hung_task_timeout_secs and panics systems with
kernel.hung_task_panic=3D1.  Blocking new readers and waiting in
wait_event_idle() would avoid both hung tasks and writer starvation.

> +
> +	ne_pci_dev_detach_enclaves(ne_pci_dev);
> +
>  	misc_deregister(ne_devs.ne_misc_dev);
> =20
>  	ne_devs.ne_pci_dev =3D NULL;
> @@ -699,6 +757,8 @@ static void ne_pci_remove(struct pci_dev *pdev)
>  	pci_disable_device(pdev);
> =20
>  	kfree(ne_pci_dev);
> +
> +	up_write(&ne_devs.lock);
>  }

[Severity: Medium]
Does ne_devs.lock need to stay held across ne_pci_dev_disable() and
ne_teardown_msix()?

Once ne_pci_dev_detach_enclaves(), misc_deregister(), and
ne_devs.ne_pci_dev =3D NULL finish, no reader can reach ne_pci_dev or
ne_misc_dev.  Holding the write lock across ne_pci_dev_disable() stalls
woken enclave processes in ioctl and close for up to 120 seconds.

The same happens in ne_pci_shutdown().  Calling up_write(&ne_devs.lock)
right after ne_devs.ne_pci_dev =3D NULL would let detached enclaves return
-ENODEV immediately.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797062400.gi=
t.graf@amazon.com?part=3D10
